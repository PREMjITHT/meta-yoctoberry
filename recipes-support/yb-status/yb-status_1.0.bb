SUMMARY = "Yoctoberry-Pi hardware & thermal health status CLI for Raspberry Pi"
LICENSE = "MIT"
LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"

SRC_URI = "file://yb-status"

S = "${UNPACKDIR}"

RDEPENDS:${PN} = "busybox"

do_install() {
    install -d ${D}${bindir}
    install -m 0755 ${UNPACKDIR}/yb-status ${D}${bindir}/yb-status
}
