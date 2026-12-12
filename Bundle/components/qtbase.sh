# Qt Core for the command line tools of MKVToolNix, Qt GUI for the GUIs of MKVToolNix and D2V Witch, with X11 as the
# only platform, which also runs on Wayland desktops with XWayland
version=6.12.1 # renovate: datasource=github-tags depName=qt/qtbase extractVersion=^v(?<version>.+)$
sources="
https://download.qt.io/official_releases/qt/6.12/6.12.1/submodules/qtbase-everywhere-src-6.12.1.tar.xz cd837bb9fd631e20439a04eaa0c2f252f19ad92fdf5adf10229d0fbc2fab2d53
"

build() {
    unpack qtbase-everywhere-src-6.12.1.tar.xz
    cd qtbase-everywhere-src-6.12.1
    cmake_build -DBUILD_SHARED_LIBS=ON -DQT_BUILD_EXAMPLES=OFF -DQT_BUILD_TESTS=OFF \
        -DFEATURE_xcb=ON -DFEATURE_opengl=OFF -DFEATURE_egl=OFF -DFEATURE_vulkan=OFF -DFEATURE_jpeg=OFF \
        -DFEATURE_dbus=OFF -DFEATURE_sql=OFF -DFEATURE_testlib=OFF -DFEATURE_xml=OFF -DFEATURE_printsupport=OFF \
        -DFEATURE_glib=OFF -DFEATURE_icu=OFF -DFEATURE_zstd=OFF -DINPUT_openssl=no \
        -DFEATURE_system_doubleconversion=OFF -DFEATURE_system_pcre2=OFF -DFEATURE_system_harfbuzz=OFF \
        -DFEATURE_system_png=OFF
    stage_license LICENSES/LGPL-3.0-only.txt LICENSES/GPL-2.0-only.txt LICENSES/GPL-3.0-only.txt
}

bundle() {
    qt_plugin_install platforms/libqxcb.so platforms/libqoffscreen.so \
        platforminputcontexts/libcomposeplatforminputcontextplugin.so imageformats/libqgif.so imageformats/libqico.so
}
