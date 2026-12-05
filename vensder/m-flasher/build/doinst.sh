# The SCSI generic driver now, and the udev rule for a unit already connected
if [ -x /sbin/modprobe ]; then
  /sbin/modprobe sg 2>/dev/null || true
fi
if [ -x /sbin/udevadm ]; then
  /sbin/udevadm control --reload 2>/dev/null || true
  /sbin/udevadm trigger --action=add --subsystem-match=scsi_generic 2>/dev/null || true
  /sbin/udevadm trigger --action=add --subsystem-match=usb --attr-match=idVendor=4c4a 2>/dev/null || true
fi
if [ -x /usr/bin/update-desktop-database ]; then
  /usr/bin/update-desktop-database -q usr/share/applications >/dev/null 2>&1
fi
if [ -e usr/share/icons/hicolor/icon-theme.cache ]; then
  if [ -x /usr/bin/gtk-update-icon-cache ]; then
    /usr/bin/gtk-update-icon-cache -f usr/share/icons/hicolor >/dev/null 2>&1
  fi
fi
