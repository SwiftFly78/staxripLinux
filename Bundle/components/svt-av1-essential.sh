# the Essential fork of SVT-AV1 by nekotrix
version=4.3.1-Essential # renovate: datasource=github-tags depName=nekotrix/SVT-AV1-Essential versioning=loose extractVersion=^v(?<version>\d+\.\d+\.\d+-Essential)$
packages="SvtAv1EncApp (SVT-AV1-Essential)"
sources="
git https://github.com/nekotrix/SVT-AV1-Essential.git 9f7ebdc5ffbe3c135b223dd618d5155b43427703
"

build() {
    unpack SVT-AV1-Essential-9f7ebdc5ffbe.tar
    cd SVT-AV1-Essential-9f7ebdc5ffbe
    cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release -DBUILD_SHARED_LIBS=OFF -DBUILD_DEC=OFF -DBUILD_TESTING=OFF
    cmake --build build
    install -D Bin/Release/SvtAv1EncApp $DESTDIR$PREFIX/svt-av1-essential/SvtAv1EncApp
    stage_license LICENSE.md PATENTS.md
}

bundle() {
    apps_install Encoders/SvtAv1EncApp-Essential svt-av1-essential/SvtAv1EncApp
}
