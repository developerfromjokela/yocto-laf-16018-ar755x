FILESEXTRAPATHS_prepend := "${THISDIR}/files:"

PR := "${PR}.1"

KMACHINE = "swi-mdm9x15"

COMPATIBLE_MACHINE_kai = "kai"

KBRANCH_kai = "${KBRANCH_DEFAULT_MDM9X15}"

# Use latest commits from KBRANCH & KMETA
SRCREV_machine_kai = "${AUTOREV}"
SRCREV_meta_kai = "${AUTOREV}"

require meta-common-kai/recipes-kernel/linux/linux-yocto_common-kai.inc