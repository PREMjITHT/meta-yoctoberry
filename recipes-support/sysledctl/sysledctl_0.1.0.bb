SUMMARY = "Linux LED class control library and CLI utility"
DESCRIPTION = "Provides libsysled for discovering and controlling Linux /sys/class/leds devices (solo, multicolor/RGB, and pattern triggers) along with the sysledctl command-line utility."
HOMEPAGE = "https://github.com/PREMjITHT/sysledctl"
BUGTRACKER = "https://github.com/PREMjITHT/sysledctl/issues"
SECTION = "console/utils"
LICENSE = "MIT"
LIC_FILES_CHKSUM = "file://LICENSE;md5=fac69a8daa5f9edfa1577ca72a01e723"

# Once tag v0.1.0 is pushed to upstream, append ';tag=v${PV}' to SRC_URI
SRC_URI = "git://github.com/PREMjITHT/sysledctl.git;protocol=https;branch=main"
SRCREV = "4e522ee4d3d4361afc2c9b9cd0788ab12c41f781"
UPSTREAM_CHECK_GITTAGREGEX = "v(?P<pver>\d+(\.\d+)+)"

inherit meson pkgconfig

PACKAGECONFIG ??= "cli"
PACKAGECONFIG[cli] = "-Dbuild_cli=true,-Dbuild_cli=false"
PACKAGECONFIG[tests] = "-Dbuild_tests=true,-Dbuild_tests=false"

PACKAGES =+ "libsysled"
FILES:libsysled = "${libdir}/libsysled.so.*"

BBCLASSEXTEND = "native nativesdk"
