# the HDR fork of SVT-AV1 by juliobbv-p
version=2027-01-02-7c021b0 # renovate: datasource=git-refs depName=https://github.com/juliobbv-p/svt-av1-hdr.git branch=main digest=7c021b0756df95d1c3d411d20a850e08b46b5d65
packages="SvtAv1EncApp (SVT-AV1-HDR)"
depends="libdovi libhdr10plus"
sources="
git https://github.com/juliobbv-p/svt-av1-hdr.git 7c021b0756df95d1c3d411d20a850e08b46b5d65
"

build() {
    unpack svt-av1-hdr-7c021b0756df.tar
    cd svt-av1-hdr-7c021b0756df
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
