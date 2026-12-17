#!/vendor/bin/sh
# Bringup-only bidirectional USB CDC-ACM (ttyGS0) console:
#   TX (watch -> host): periodic mount + getprop + dmesg + logcat snapshots
#   RX (host -> watch): "REBOOT_BOOTLOADER" arms BCB & reboots to ABL fastboot,
#                       "SNAP" triggers an immediate log snapshot.

exec >/dev/kmsg 2>&1
echo "<6>opwatch_early_kmsg: starting bidirectional USB CDC-ACM console"

mkdir -p /config 2>/dev/null || true
mount -t configfs none /config 2>/dev/null || true

G="/config/usb_gadget/g0"
mkdir -p "$G" "$G/strings/0x409" "$G/configs/c.1/strings/0x409" "$G/functions/acm.0"
echo "0x18d1" > "$G/idVendor"
echo "0x4ee7" > "$G/idProduct"
echo "OpWatch" > "$G/strings/0x409/manufacturer"
echo "OpWatch-EarlyKmsg" > "$G/strings/0x409/product"
echo "opwatch17" > "$G/strings/0x409/serialnumber"
echo "acm" > "$G/configs/c.1/strings/0x409/configuration"
ln -s "$G/functions/acm.0" "$G/configs/c.1/f1" 2>/dev/null || true

UDC=""
for i in 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20; do
    if [ -e /sys/class/udc/4e00000.dwc3 ]; then
        UDC="4e00000.dwc3"
        break
    fi
    for p in /sys/class/udc/*; do
        if [ -e "$p" ]; then
            UDC=$(basename "$p")
            break
        fi
    done
    [ -n "$UDC" ] && break
    sleep 0.5
done

[ -n "$UDC" ] || exit 1
echo "$UDC" > "$G/UDC"
echo "<6>opwatch_early_kmsg: bound CDC-ACM to UDC=$UDC"

for i in 1 2 3 4 5 6 7 8 9 10; do
    [ -c /dev/ttyGS0 ] && break
    sleep 0.5
done
[ -c /dev/ttyGS0 ] || exit 1

dump_snap() {
    local tag="$1"
    {
        echo "========== OPWATCH_SNAP round=$tag =========="
        echo "--- MOUNTS ---"
        mount | grep -E " /data | /metadata | /cache | /vendor/firmware_mnt " 2>/dev/null || true
        echo "--- PROPS ---"
        getprop | grep -E "ro\.opwatch|ro\.crypto|sys\.boot|init\.svc\.|vold\.|apexd\.|sys\.usb|vendor\.usb" 2>/dev/null || true
        echo "--- DMESG TAIL (150) ---"
        (/system/bin/dmesg 2>/dev/null || /vendor/bin/toybox_vendor dmesg 2>/dev/null) | grep -v "avc:  denied" | tail -n 150 || true
        echo "--- LOGCAT TAIL (120) ---"
        /system/bin/logcat -d -v time 2>/dev/null | tail -n 120 || true
        echo "========== END_SNAP round=$tag =========="
    } > /dev/ttyGS0 2>/dev/null || true
}

# Background command receiver on /dev/ttyGS0
(
    while true; do
        if read -r cmd < /dev/ttyGS0; then
            cmd=$(echo "$cmd" | tr -d '\r\n')
            case "$cmd" in
                REBOOT_BOOTLOADER)
                    echo "<6>opwatch_early_kmsg: received REBOOT_BOOTLOADER over ttyGS0"
                    echo "ACK:REBOOT_BOOTLOADER" > /dev/ttyGS0 2>/dev/null || true
                    /vendor/bin/opwatch_bcb_failsafe arm 2>/dev/null || true
                    sync
                    setprop sys.powerctl reboot,bootloader
                    sleep 2
                    /system/bin/reboot bootloader 2>/dev/null || true
                    sleep 2
                    echo b > /proc/sysrq-trigger 2>/dev/null || true
                    ;;
                SNAP)
                    dump_snap "ondemand"
                    ;;
            esac
        else
            sleep 0.5
        fi
    done
) &

# Periodic snapshots for the first ~2 minutes
for round in 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20; do
    sleep 5
    dump_snap "$round"
done
# Keep command listener alive indefinitely
wait
