#DESCRIPTION = "Ficosa iproute2 configuration"
#LICENSE = "CLOSED"
#PR = "r0"

FILESEXTRAPATHS_prepend := "${THISDIR}/files:"
SRC_URI_append = "file://rt_tables"

do_install_append(){
	install -d ${D}${sysconfdir}/iproute2

	install -m 0755 ${WORKDIR}/rt_tables -D ${D}${sysconfdir}/iproute2/rt_tables
}
