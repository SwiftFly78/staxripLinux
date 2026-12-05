# for libass, without GLib
version=15.2.0 # renovate: datasource=github-releases depName=harfbuzz/harfbuzz
sources="
https://github.com/harfbuzz/harfbuzz/releases/download/15.2.0/harfbuzz-15.2.0.tar.xz e2ec49090744383cdbe7df808c1cedaafba06a97be8dc4211fe546ba585f12cb
"

build() {
    unpack harfbuzz-15.2.0.tar.xz
    cd harfbuzz-15.2.0
    meson_build -Ddefault_library=static -Db_staticpic=true -Dfreetype=enabled -Dglib=disabled -Dgobject=disabled \
        -Dcairo=disabled -Dchafa=disabled -Dicu=disabled -Dgraphite2=disabled -Dtests=disabled -Ddocs=disabled \
        -Dutilities=disabled -Dintrospection=disabled
    stage_license COPYING
}
