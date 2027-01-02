# the library StaxRip reads the media info with
version=26.12 # renovate: datasource=github-tags depName=MediaArea/MediaInfoLib extractVersion=^v(?<version>.+)$
packages=MediaInfo
depends="zenlib"
sources="
https://mediaarea.net/download/source/libmediainfo/26.12/libmediainfo_26.12.tar.xz 9d240c8b55fa5581eab8ef7422dfa60d380c55f2503c793fb453bb6b2a88413a
"

build() {
    unpack libmediainfo_26.12.tar.xz
    cd MediaInfoLib/Project/CMake
    cmake_build -DBUILD_SHARED_LIBS=ON -DBUILD_ZLIB=OFF -DBUILD_ZENLIB=OFF
    stage_license ../../LICENSE
}

bundle() {
    apps_install Support/MediaInfo.NET lib/libmediainfo.so.0
}
