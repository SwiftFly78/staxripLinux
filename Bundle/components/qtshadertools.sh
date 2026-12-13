# Qt Multimedia needs its shader compiler to build
version=6.12.1 # renovate: datasource=github-tags depName=qt/qtshadertools extractVersion=^v(?<version>.+)$
depends="qtbase"
sources="
https://download.qt.io/official_releases/qt/6.12/6.12.1/submodules/qtshadertools-everywhere-src-6.12.1.tar.xz f8c5b9c91eca0927198918c537d1b4d515f96dc9a3b178a88a1ff1d2f85c7877
"

build() {
    unpack qtshadertools-everywhere-src-6.12.1.tar.xz
    cd qtshadertools-everywhere-src-6.12.1
    cmake_build -DQT_BUILD_EXAMPLES=OFF -DQT_BUILD_TESTS=OFF
    stage_license LICENSES/LGPL-3.0-only.txt LICENSES/GPL-2.0-only.txt LICENSES/GPL-3.0-only.txt
}
