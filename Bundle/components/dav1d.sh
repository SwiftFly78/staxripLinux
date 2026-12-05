# the AV1 decoder of FFmpeg and ffms2
version=1.5.5 # renovate: datasource=gitlab-tags depName=videolan/dav1d registryUrl=https://code.videolan.org
sources="
https://downloads.videolan.org/pub/videolan/dav1d/1.5.5/dav1d-1.5.5.tar.xz ca96b1d0ba3f01f55de7231d775892b64994ba061aaeeaaa4f662a390b3abf9e
"

build() {
    unpack dav1d-1.5.5.tar.xz
    cd dav1d-1.5.5
    meson_build -Denable_tools=false -Denable_tests=false
    stage_license COPYING
}
