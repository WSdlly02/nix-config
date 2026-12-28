skip() {
  echo "Skipping iGPU passthrough: $*"
  exit 0
}

pci=/sys/bus/pci/devices
dGPU="0000:03:00.0"
dGPU_ID="1002:73df"
iGPU="0000:13:00.0"
iGPU_ID="1002:13c0"
iGPU_audio="0000:13:00.1"
iGPU_audio_ID="1002:1640"

get_pci_id() {
  read -r vendor <"$1/vendor" && read -r device <"$1/device" || return 1
  echo "${vendor#0x}:${device#0x}"
}

[ "$(get_pci_id "$pci/$dGPU")" = $dGPU_ID ] &&
  [ "$(cat "$pci/$dGPU/boot_vga")" = 1 ] || skip "unexpected boot GPU"
[ "$(get_pci_id "$pci/$iGPU")" = $iGPU_ID ] &&
  [ "$(cat "$pci/$iGPU/boot_vga")" = 0 ] &&
  [ "$(get_pci_id "$pci/$iGPU_audio")" = $iGPU_audio_ID ] || skip "unexpected iGPU or audio"
for dev in "$pci/$iGPU" "$pci/$iGPU_audio"; do
  [ -d "$dev/iommu_group" ] || skip "no IOMMU group for $dev"
  [ ! -L "$dev/driver" ] || skip "$dev already in use"
done

# The module's ids apply bus-wide. Never claim another matching device.
for dev in "$pci"/*; do
  case "$dev" in "$pci/$iGPU" | "$pci/$iGPU_audio") continue ;; esac
  id=$(get_pci_id "$dev") || skip "cannot identify $dev"
  case "$id" in $iGPU_ID | $iGPU_audio_ID) skip "duplicate PCI ID at $dev" ;; esac
done

modprobe vfio-pci ids=$iGPU_ID,$iGPU_audio_ID || skip "cannot load vfio-pci"
for dev in "$pci/$iGPU" "$pci/$iGPU_audio"; do
  [ "$dev/driver" -ef /sys/bus/pci/drivers/vfio-pci ] || skip "$dev did not bind"
done
# /run survives switch-root. Only this boot's reserved devices are safe.
printf '%s\n' "$iGPU" "$iGPU_audio" >/run/igpu-vfio
echo "Reserved $iGPU and $iGPU_audio for passthrough"
