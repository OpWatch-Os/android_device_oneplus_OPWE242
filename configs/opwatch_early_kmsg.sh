#!/vendor/bin/sh
# Bringup-only live USB CDC-ACM (ttyGS0) dmesg streamer.
# Exposes /dev/ttyACM0 on host right from early-init so we can read kernel & init
# logs even if mount_all / vold / apexd / adbd / SurfaceFlinger fail later.

exec >/dev/kmsg 2>&1
echo "<6>opwatch_early_kmsg: starting USB CDC-ACM console"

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

if [ -z "$UDC" ]; then
    echo "<3>opwatch_early_kmsg: no UDC found in /sys/class/udc"
    exit 1
fi

echo "$UDC" > "$G/UDC"
echo "<6>opwatch_early_kmsg: bound CDC-ACM to UDC=$UDC"

for i in 1 2 3 4 5 6 7 8 9 10; do
    [ -c /dev/ttyGS0 ] && break
    sleep 0.5
done

if [ ! -c /dev/ttyGS0 ]; then
    echo "<3>opwatch_early_kmsg: /dev/ttyGS0 did not appear"
    exit 1
fi

# Periodically flush full dmesg snapshots + key properties to /dev/ttyGS0 so host
# never misses early lines even if /dev/ttyACM0 is opened a few seconds after boot.
for round in 1 2 3 4 5 6 7 8 9 10 11 12; do
    sleep 3
    {
        echo "========== OPWATCH_KMSG_SNAPSHOT round=$round =========="
        /system/bin/dmesg 2>/dev/null || /vendor/bin/toybox_vendor dmesg 2>/dev/null || true
        echo "---------- OPWATCH_PROPS round=$round ----------"
        getprop | grep -E "ro\.opwatch|ro\.product\.|ro\.boot\.|sys\.boot|init\.svc\.|vendor\.all|vold\.|apexd\.|hwservicemanager" 2>/dev/null || true
        echo "========== END_SNAPSHOT round=$round =========="
    } > /dev/ttyGS0 2>/dev/null || true
done
