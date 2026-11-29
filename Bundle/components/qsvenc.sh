# built with the libraries of the bundle, its releases link static libraries whose source isn't published
version=8.38 # renovate: datasource=github-tags depName=rigaya/QSVEnc
packages="QSVEncC"
depends="ffmpeg libass libplacebo libdovi libhdr10plus vapoursynth avisynthplus vulkan-headers opencl-headers"
sources="
git https://github.com/rigaya/QSVEnc.git c95f8dfecc8c05c7685bb8e2ded9cfbb1420362c
"

build() {
    unpack QSVEnc-c95f8dfecc8c.tar
    cd QSVEnc-c95f8dfecc8c
    # the setup builds the bundled oneVPL into the build folder, with DESTDIR its install would end up there
    env -u DESTDIR meson setup build --prefix=$PREFIX --libdir=lib --buildtype=release -Denable_vulkan=true \
        -Denable_libplacebo=true -Denable_vmaf=disabled -Denable_libvship=disabled -Denable_openvino=false
    ninja -C build
    ninja -C build install
    stage_license license.txt
}

bundle() {
    apps_install Encoders/QSVEncC bin/qsvencc
}
