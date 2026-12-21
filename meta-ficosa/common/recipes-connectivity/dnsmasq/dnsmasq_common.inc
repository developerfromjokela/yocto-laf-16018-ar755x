# Copyright (C) 2015 Ficosa international

FILESEXTRAPATHS_prepend := "${THISDIR}/files:"
SRC_URI += "file://dnsmasq.conf"

do_install_append() {
        install -m 644 ${WORKDIR}/dnsmasq.conf ${D}${sysconfdir}/
}


CONFFILES_${PN} = "${sysconfdir}/dnsmasq.conf ${sysconfdir}/hosts.dnsmasq"
