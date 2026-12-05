# the HDR fork of SVT-AV1 by juliobbv-p
version=2026-12-05-22f52ae # renovate: datasource=git-refs depName=https://github.com/juliobbv-p/svt-av1-hdr.git branch=main digest=22f52ae624fc9e11fbe8f49ef843c288a57c439a
packages="SvtAv1EncApp (SVT-AV1-HDR)"
depends="libdovi libhdr10plus"
sources="
git https://github.com/juliobbv-p/svt-av1-hdr.git 22f52ae624fc9e11fbe8f49ef843c288a57c439a
"

build() {
    unpack svt-av1-hdr-22f52ae624fc.tar
    cd svt-av1-hdr-22f52ae624fc
    # Dolby Vision and HDR10+ metadata with libdovi and libhdr10plus
    cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release -DBUILD_SHARED_LIBS=OFF -DBUILD_DEC=OFF -DBUILD_TESTING=OFF \
        -DLIBDOVI_FOUND=ON -DLIBHDR10PLUS_RS_FOUND=ON
    cmake --build build
    install -D Bin/Release/SvtAv1EncApp $DESTDIR$PREFIX/svt-av1-hdr/SvtAv1EncApp
    stage_license LICENSE.md PATENTS.md
}

bundle() {
    apps_install Encoders/SvtAv1EncApp-Hdr svt-av1-hdr/SvtAv1EncApp
}
