# for the GUI of MKVToolNix, its icons are SVG files
version=6.12.1 # renovate: datasource=github-tags depName=qt/qtsvg extractVersion=^v(?<version>.+)$
depends="qtbase"
sources="
https://download.qt.io/official_releases/qt/6.12/6.12.1/submodules/qtsvg-everywhere-src-6.12.1.tar.xz 6a7157a9a0556a129ae6582c7fbe57a0d6c0b83083cfcbd38d5d4a93b30c46e1
"

build() {
    unpack qtsvg-everywhere-src-6.12.1.tar.xz
    cd qtsvg-everywhere-src-6.12.1
    cmake_build -DQT_BUILD_EXAMPLES=OFF -DQT_BUILD_TESTS=OFF
    stage_license LICENSES/LGPL-3.0-only.txt LICENSES/GPL-2.0-only.txt LICENSES/GPL-3.0-only.txt
}

bundle() {
    qt_plugin_install iconengines/libqsvgicon.so imageformats/libqsvg.so
}
