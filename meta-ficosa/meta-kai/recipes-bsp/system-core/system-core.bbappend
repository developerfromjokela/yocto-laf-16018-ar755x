FILESEXTRAPATHS_prepend := "${THISDIR}/files:"

SRC_URI_append = " file://composition-ficosa"

do_install_append() {
	install -m 0755 ${WORKDIR}/composition-ficosa -D ${D}${bindir}/usb/compositions/ficosa
	rm ${D}${bindir}/usb/boot_hsusb_composition
	rm ${D}${bindir}/usb/boot_hsic_composition
	ln -s /usr/bin/usb/compositions/ficosa ${D}${bindir}/usb/boot_hsusb_composition
	ln -s /usr/bin/usb/compositions/ficosa ${D}${bindir}/usb/boot_hsic_composition
}
