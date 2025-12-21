FILESEXTRAPATHS:prepend := "${THISDIR}/files:"
SRC_URI += "file://0001-add-ili9341-device-tree.patch"

# KERNEL_CONFIG_FRAGMENTS:append = " ${WORKDIR}/myconfig.cfg"