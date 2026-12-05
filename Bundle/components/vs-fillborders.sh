version=5 # renovate: datasource=github-tags depName=dubhater/vapoursynth-fillborders extractVersion=^v(?<version>.+)$
packages="
FillBorders vs
"
depends="vapoursynth"
sources="
git https://github.com/dubhater/vapoursynth-fillborders.git 8c08a36bd3638f7030abc2da3acb0452113fa14a
"

build() {
    unpack vapoursynth-fillborders-8c08a36bd363.tar
    cd vapoursynth-fillborders-8c08a36bd363
    meson_plugin
    plugin_install '*fillborders*.so*' Plugins/VS/FillBorders libfillborders.so
    stage_license_files
}

bundle() {
    plugin_bundle Plugins/VS/FillBorders
}
