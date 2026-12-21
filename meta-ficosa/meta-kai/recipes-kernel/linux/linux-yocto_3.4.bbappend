FILESEXTRAPATHS_prepend := "${THISDIR}/files:"

PR := "${PR}.1"

KMACHINE = "swi-mdm9x15"

COMPATIBLE_MACHINE_kai = "kai"

KBRANCH_kai = "${KBRANCH_DEFAULT_MDM9X15}"

SRC_URI += "file://0003-kernel-USB-ACM-switch-AT-MODEM-port-from-SERIAL-function-to.patch"
SRC_URI += "file://0004-USB-enumeration-use-the-number-in-the-table-without-.patch"
SRC_URI += "file://0005-wake_n_for_drx.patch"
SRC_URI += "file://0009-remove_uart_drx_wakeup.patch"

# Use latest commits from KBRANCH & KMETA
SRCREV_machine_kai = "${AUTOREV}"
SRCREV_meta_kai = "${AUTOREV}"

require meta-common-kai/recipes-kernel/linux/linux-yocto_common-kai.inc
