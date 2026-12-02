SUMMARY = "Generic Linux LED class control library (libsysled) and CLI utility (sysledctl)"
DESCRIPTION = "Provides libsysled for discovering and controlling Linux /sys/class/leds devices (solo, multicolor/RGB, and pattern triggers) along with the sysledctl command-line utility."
HOMEPAGE = "https://github.com/PREMjITHT/sysledctl"
LICENSE = "MIT"
LIC_FILES_CHKSUM = "file://LICENSE;md5=fac69a8daa5f9edfa1577ca72a01e723"

SRC_URI = "git://github.com/PREMjITHT/sysledctl.git;protocol=https;branch=main"
SRCREV = "4e522ee4d3d4361afc2c9b9cd0788ab12c41f781"

PV = "0.1.0+git"

inherit meson pkgconfig

PACKAGECONFIG ??= "cli"
PACKAGECONFIG[cli] = "-Dbuild_cli=true,-Dbuild_cli=false"
PACKAGECONFIG[tests] = "-Dbuild_tests=true,-Dbuild_tests=false"

PACKAGES =+ "${PN}-ctl"

FILES:${PN}           = "${libdir}/libsysled.so.*"
FILES:${PN}-ctl       = "${bindir}/sysledctl"
FILES:${PN}-dev       = "${includedir}/sysled/sysled.h \
                         ${libdir}/libsysled.so \
                         ${libdir}/pkgconfig/sysled.pc"
FILES:${PN}-staticdev = "${libdir}/libsysled.a"

BBCLASSEXTEND = "native nativesdk"
