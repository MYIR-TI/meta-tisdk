PR:append = "_tisdk_0"

# Add the bbappend files directory to the file search path
FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

SRC_URI += "file://emptty.service"

# Disable emptty for tisdk-display-cluster-image
SYSTEMD_AUTO_ENABLE:${PN} = "${@oe.utils.conditional("DISPLAY_CLUSTER_ENABLE", "1", "disable", "enable", d)}"

# Always disable emptty for AM62SIP
SYSTEMD_AUTO_ENABLE:${PN}:am62xxsip-evm = "disable"

# Always disable emptty for AM62L
SYSTEMD_AUTO_ENABLE:${PN}:am62lxx-evm = "disable"

# Always disable emptty for AM64X
SYSTEMD_AUTO_ENABLE:${PN}:am64xx-evm = "disable"

# Override emptty.service with custom configuration
# This ensures emptty starts after systemd-user-sessions and uses the correct settings
do_install:append() {
    if ${@bb.utils.contains('DISTRO_FEATURES','systemd','true','false',d)}; then
        install -D -p -m0644 ${WORKDIR}/emptty.service ${D}${systemd_system_unitdir}/emptty.service
    fi
}