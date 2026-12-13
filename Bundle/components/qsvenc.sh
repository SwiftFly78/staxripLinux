# built with the libraries of the bundle, its releases link static libraries whose source isn't published
version=8.39 # renovate: datasource=github-tags depName=rigaya/QSVEnc
packages="QSVEncC"
depends="ffmpeg libass libplacebo libdovi libhdr10plus vapoursynth avisynthplus vulkan-headers opencl-headers"
sources="
git https://github.com/rigaya/QSVEnc.git ec2816d26a7a86b8f76bff88a253991bb3b842aa
"

build() {
    unpack QSVEnc-ec2816d26a7a.tar
    cd QSVEnc-ec2816d26a7a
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
