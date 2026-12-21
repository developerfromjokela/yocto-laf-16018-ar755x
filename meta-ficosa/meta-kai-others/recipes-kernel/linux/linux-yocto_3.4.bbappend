FILESEXTRAPATHS_prepend := "${THISDIR}/files:"

COMPATIBLE_MACHINE_kai-others = "kai-others"

KBRANCH_kai-others = "${KBRANCH_DEFAULT_MDM9X15}"

# Use latest commits from KBRANCH & KMETA
SRCREV_machine_kai-others = "${AUTOREV}"
SRCREV_meta_kai-others = "${AUTOREV}"

SRC_URI += "file://0001-fix_mute_issue_for_second_voice_prompt.patch"
