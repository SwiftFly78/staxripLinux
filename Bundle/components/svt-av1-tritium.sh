# the Tritium fork of SVT-AV1 by Uranite
version=2026-12-19-6d20f8d # renovate: datasource=git-refs depName=https://github.com/Uranite/svt-av1-tritium.git branch=main digest=6d20f8d75f4b514c1053bca9a8d5cc1753ce5038
packages="SvtAv1EncApp (SVT-AV1-Tritium)"
depends="libdovi libhdr10plus"
sources="
git https://github.com/Uranite/svt-av1-tritium.git 6d20f8d75f4b514c1053bca9a8d5cc1753ce5038
"

build() {
    unpack svt-av1-tritium-6d20f8d75f4b.tar
    cd svt-av1-tritium-6d20f8d75f4b
    # Dolby Vision and HDR10+ metadata with libdovi and libhdr10plus, the motion-compensated denoiser makes the
    # binary GPL-3.0-or-later
    cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release -DBUILD_SHARED_LIBS=OFF -DBUILD_DEC=OFF -DBUILD_TESTING=OFF \
        -DLIBDOVI_FOUND=ON -DLIBHDR10PLUS_RS_FOUND=ON -DENABLE_GPL_MVUTENSILS=ON
    cmake --build build
    install -D Bin/Release/SvtAv1EncApp $DESTDIR$PREFIX/svt-av1-tritium/SvtAv1EncApp
    stage_license LICENSE.md PATENTS.md LICENSE-GPLv3.txt
}

bundle() {
    apps_install Encoders/SvtAv1EncApp-Tritium svt-av1-tritium/SvtAv1EncApp
}
