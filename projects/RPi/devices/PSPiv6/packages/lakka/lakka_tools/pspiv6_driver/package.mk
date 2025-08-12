# SPDX-License-Identifier: GPL-3.0-or-later
# 2025 Bademus

PKG_NAME="pspiv6_driver"
PKG_VERSION="b4df9dc4c2fa780fef45bb6c26bdfbaf7f866938"
PKG_LICENSE="OSS"
PKG_SITE="https://github.com/othermod/PSPi-Version-6"
PKG_URL="${PKG_SITE}/archive/${PKG_VERSION}.tar.gz"
PKG_DEPENDS_TARGET="toolchain linux systemd libraspberrypi libpng libasound2"
PKG_LONGDESC="Driver for PSPiv6 custom hardware"
PKG_TOOLCHAIN="make"

makeinstall_target() {
  mkdir -p $INSTALL/usr/bin/
  cp -v main mouse osd ${INSTALL}/usr/bin/
  cp -v ${PKG_DIR}/scripts/* ${INSTALL}/usr/bin
  cp -v pspi.conf /etc/
}

post_install() {
  enable_service main.service
  enable_service osd.service
  enable_service mouse.service
}

unpack() {
  mkdir -p "$PKG_BUILD"
  tar -xzf "$PKG_SOURCE_ARCHIVE" -C "$PKG_BUILD" --strip-components=3 --wildcards */rpi/drivers/*
}
