FILESEXTRAPATHS_prepend := "${THISDIR}/files:"

LINUX_VERSION = "3.4.91"

PR := "${PR}.1"

SRC_URI += "file://6003_PPP.cfg"
SRC_URI += "file://6005_Usb_gadget_configuration.cfg"
#SRC_URI += "file://0001-FICOSA-kernel-USB-ACM-switch-AT-MODEM-port-from-SERIAL-function-to-ttyUSB4.patch"
#SRC_URI += "file://0002-USB-drv-patch-change-adb-diag-interfaces-order.patch"

# Use latest commits from KBRANCH & KMETA
SRCREV_machine_swi-mdm9x15 = "${AUTOREV}"
SRCREV_meta_swi-mdm9x15 = "${AUTOREV}"
