FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

# Custom kernel config fragments
SRC_URI += "file://workshop.cfg"
SRC_URI += "file://workshop-driver.c"

# Enable additional debugging
KERNEL_FEATURES:append = " features/debug/printk.scc"
KERNEL_FEATURES:append = " features/debug/debug-kernel.scc"

do_configure:prepend() {
    cp ${WORKDIR}/workshop-driver.c ${S}/drivers/misc/
    echo "obj-\$(CONFIG_WORKSHOP_DRIVER) += workshop-driver.o" >> ${S}/drivers/misc/Makefile
    sed -i '/endmenu/i\\nconfig WORKSHOP_DRIVER\n\ttristate "Workshop Driver"\n' ${S}/drivers/misc/Kconfig
}
