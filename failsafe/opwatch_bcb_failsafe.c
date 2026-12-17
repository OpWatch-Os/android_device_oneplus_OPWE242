// SPDX-License-Identifier: Apache-2.0
// Copyright 2026 OpWatch-Os contributors
//
// Boot failsafe helper for A-only OnePlus Watch 3 (OPWE242 / OPWWE251).
//
// Usage:
//   opwatch_bcb_failsafe arm     -> writes BCB "bootonce-bootloader" to misc[0..31]
//   opwatch_bcb_failsafe disarm  -> clears misc[0..31] if it holds "bootonce-bootloader"
//
// Only the 32-byte bootloader_message.command field at offset 0 is touched;
// all remaining bytes of misc (status, recovery, stage, OEM fields) are preserved.

#include <errno.h>
#include <fcntl.h>
#include <stdarg.h>
#include <stdio.h>
#include <string.h>
#include <sys/system_properties.h>
#include <unistd.h>

#define BCB_CMD_SIZE 32
#define BCB_BOOTONCE_CMD "bootonce-bootloader"

static const char *const kMiscPaths[] = {
    "/dev/block/bootdevice/by-name/misc",
    "/dev/block/by-name/misc",
};

static void klog(const char *fmt, ...) {
    int fd = open("/dev/kmsg", O_WRONLY | O_CLOEXEC);
    if (fd < 0) return;

    char buf[256];
    int prefix = snprintf(buf, sizeof(buf), "<6>opwatch_bcb_failsafe: ");
    if (prefix < 0 || prefix >= (int)sizeof(buf)) {
        close(fd);
        return;
    }

    va_list ap;
    va_start(ap, fmt);
    int n = vsnprintf(buf + prefix, sizeof(buf) - (size_t)prefix, fmt, ap);
    va_end(ap);

    if (n > 0) {
        size_t total = (size_t)prefix + (size_t)n;
        if (total >= sizeof(buf)) total = sizeof(buf) - 1;
        (void)write(fd, buf, total);
    }
    close(fd);
}

static int is_charger_mode(void) {
    char val[PROP_VALUE_MAX] = {0};
    if (__system_property_get("ro.bootmode", val) > 0 && strcmp(val, "charger") == 0) {
        return 1;
    }
    memset(val, 0, sizeof(val));
    if (__system_property_get("ro.boot.mode", val) > 0 && strcmp(val, "charger") == 0) {
        return 1;
    }
    return 0;
}

static int open_misc(const char **opened_path) {
    for (int attempt = 0; attempt < 10; ++attempt) {
        for (size_t i = 0; i < sizeof(kMiscPaths) / sizeof(kMiscPaths[0]); ++i) {
            int fd = open(kMiscPaths[i], O_RDWR | O_CLOEXEC);
            if (fd >= 0) {
                *opened_path = kMiscPaths[i];
                return fd;
            }
        }
        usleep(50000);
    }
    return -1;
}

static int write_exact(int fd, const void *buf, size_t len, off_t offset) {
    const unsigned char *p = (const unsigned char *)buf;
    size_t done = 0;
    while (done < len) {
        ssize_t w = pwrite(fd, p + done, len - done, offset + (off_t)done);
        if (w < 0) {
            if (errno == EINTR) continue;
            return -1;
        }
        done += (size_t)w;
    }
    return fsync(fd);
}

static int read_exact(int fd, void *buf, size_t len, off_t offset) {
    unsigned char *p = (unsigned char *)buf;
    size_t done = 0;
    while (done < len) {
        ssize_t r = pread(fd, p + done, len - done, offset + (off_t)done);
        if (r <= 0) {
            if (r < 0 && errno == EINTR) continue;
            return -1;
        }
        done += (size_t)r;
    }
    return 0;
}

int main(int argc, char **argv) {
    if (argc != 2 || (strcmp(argv[1], "arm") != 0 && strcmp(argv[1], "disarm") != 0)) {
        klog("invalid usage (expected: arm | disarm)\n");
        return 2;
    }

    int is_arm = (strcmp(argv[1], "arm") == 0);
    if (is_arm && is_charger_mode()) {
        klog("charger mode detected, skipping arm\n");
        return 0;
    }

    const char *path = NULL;
    int fd = open_misc(&path);
    if (fd < 0) {
        klog("failed to open misc partition: errno=%d\n", errno);
        return 1;
    }

    char cmd[BCB_CMD_SIZE];
    memset(cmd, 0, sizeof(cmd));

    if (is_arm) {
        memcpy(cmd, BCB_BOOTONCE_CMD, strlen(BCB_BOOTONCE_CMD));
        if (write_exact(fd, cmd, sizeof(cmd), 0) != 0) {
            klog("failed to arm %s: errno=%d\n", path, errno);
            close(fd);
            return 1;
        }
        klog("armed '%s' in %s\n", BCB_BOOTONCE_CMD, path);
    } else {
        char cur[BCB_CMD_SIZE];
        if (read_exact(fd, cur, sizeof(cur), 0) != 0) {
            klog("failed to read %s for disarm: errno=%d\n", path, errno);
            close(fd);
            return 1;
        }
        if (strncmp(cur, BCB_BOOTONCE_CMD, strlen(BCB_BOOTONCE_CMD)) != 0) {
            klog("misc command is not '%s', leaving untouched\n", BCB_BOOTONCE_CMD);
            close(fd);
            return 0;
        }
        if (write_exact(fd, cmd, sizeof(cmd), 0) != 0) {
            klog("failed to disarm %s: errno=%d\n", path, errno);
            close(fd);
            return 1;
        }
        klog("disarmed '%s' in %s (boot completed)\n", BCB_BOOTONCE_CMD, path);
    }

    close(fd);
    return 0;
}
