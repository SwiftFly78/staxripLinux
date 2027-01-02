version=r10 # renovate: datasource=github-tags depName=HomeOfVapourSynthEvolution/VapourSynth-Deblock versioning=regex:^[rR](?<major>\d+)(?:\.(?<minor>\d+))?$
packages="
Deblock vs
"
depends="vapoursynth"
sources="
git https://github.com/HomeOfVapourSynthEvolution/VapourSynth-Deblock.git 1c55d97e51c48eda2c18fe163d3de33a21d0efeb
"

build() {
    unpack VapourSynth-Deblock-1c55d97e51c4.tar
    cd VapourSynth-Deblock-1c55d97e51c4
    meson_plugin
    plugin_install 'deblock.so' Plugins/VS/Deblock libDeblock.so
    stage_license_files
}

bundle() {
    plugin_bundle Plugins/VS/Deblock
}
