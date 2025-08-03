SUMMARY = "Hello World Kernel Module"
LICENSE = "GPL-2.0-only"
LIC_FILES_CHKSUM = "file://COPYING;md5=..."

inherit module

SRC_URI = "file://hello.c \
           file://Makefile \
           file://COPYING"

S = "${WORKDIR}"

# Automatically generates kernel-module-hello package
RPROVIDES:${PN} += "kernel-module-hello"