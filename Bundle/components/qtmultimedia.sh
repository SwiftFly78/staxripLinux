# for the GUI of MKVToolNix, which links it but only uses it for sounds after the jobs, so it's built without media
# backend and audio output, the DMA-BUF import of video frames needs the EGL that Qt Base is built without
version=6.12.1 # renovate: datasource=github-tags depName=qt/qtmultimedia extractVersion=^v(?<version>.+)$
depends="qtbase qtshadertools"
sources="
https://download.qt.io/official_releases/qt/6.12/6.12.1/submodules/qtmultimedia-everywhere-src-6.12.1.tar.xz 5a125bc2bede8c6512296e0f3204a9922741fd144fcae7d4a66b3c007bb125e3
"

build() {
    unpack qtmultimedia-everywhere-src-6.12.1.tar.xz
    cd qtmultimedia-everywhere-src-6.12.1
    cmake_build -DQT_BUILD_EXAMPLES=OFF -DQT_BUILD_TESTS=OFF -DFEATURE_ffmpeg=OFF -DFEATURE_gstreamer=OFF \
        -DFEATURE_spatialaudio=OFF -DFEATURE_pulseaudio=OFF -DFEATURE_linux_dmabuf=OFF -DFEATURE_vaapi=OFF
    stage_license LICENSES/LGPL-3.0-only.txt LICENSES/GPL-2.0-only.txt LICENSES/GPL-3.0-only.txt
}
