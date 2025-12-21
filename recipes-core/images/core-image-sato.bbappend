SUMMARY = "My custom Linux Image"
IMAGE_INSTALL = "packagegroup-core-boot ${CORE_IMAGE_EXTRA_INSTALL}"
IMAGE_LINGUAS = " "
LICENSE = "MIT"
inherit core-image

inherit extrausers
#Change root password to test
PASSWD = "\$5\$y9Aeg5ctwntRHo/g\$CAKtoTfQg7VPGfVAMGo5ZG/0GJLn3AD0JdoQ.i0dDFC"
EXTRA_USERS_PARAMS = "\
    usermod -p '${PASSWD}' root; \
    "

#Network  và ssh package
IMAGE_INSTALL:append = " \
    dhcpcd \
    iw \
    wpa-supplicant \
    linux-firmware \
    net-tools \
    iproute2 \
    openssh \
"
 
#SSH VSCode server package
IMAGE_INSTALL:append = " \
    bash \
    tar \
    xz \
    procps \
    coreutils \
    curl \
    libgcc \
    libstdc++ \
    libatomic \
    opkg \
"

#To enable ili9341 remember to change in local.conf like this 
# PACKAGE_CLASSES = "package_ipk"

#Chuyển sang systemd, chạy adbd service
# DISTRO_FEATURES:append = " systemd "
# VIRTUAL-RUNTIME_init_manager = "systemd"
# DISTRO_FEATURES_BACKFILL_CONSIDERED += "sysvinit"
# VIRTUAL-RUNTIME_initscripts = ""
 
# #Thêm hỗ trợ usb
# KERNEL_MODULE_AUTOLOAD:append = " evdev usbhid "
 
# #Thêm package android tool 
# IMAGE_INSTALL:append = "android-tools android-tools-adbd"
# PREFERRED_PROVIDER_android-tools-conf = "android-tools-conf-configfs"
# IMAGE_INSTALL:append = " kernel-modules kernel-module-evdev libgpiod-tools fbset"
# KERNEL_MODULE_AUTOLOAD:append = " evdev usbhid "