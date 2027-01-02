version=r4 # renovate: datasource=github-tags depName=HomeOfVapourSynthEvolution/VapourSynth-DCTFilter versioning=regex:^[rR](?<major>\d+)(?:\.(?<minor>\d+))?$
packages="
DCTFilter vs
"
depends="vapoursynth"
sources="
git https://github.com/HomeOfVapourSynthEvolution/VapourSynth-DCTFilter.git 56f0a878c5de25e7c4d08bdddde994401ea70901
"

build() {
    unpack VapourSynth-DCTFilter-56f0a878c5de.tar
    cd VapourSynth-DCTFilter-56f0a878c5de
    lock_thread_maps
    meson_plugin
    plugin_install '*dctfilter*.so*' Plugins/VS/DCTFilter libDCTFilter.so
    stage_license_files
}

bundle() {
    plugin_bundle Plugins/VS/DCTFilter
}
