# the static build of the release, the sources contain the source code of the same release
version=0.8.0 # renovate: datasource=github-releases depName=truehdd/truehdd
packages="Truehdd"
sources="
https://github.com/truehdd/truehdd/releases/download/0.8.0/truehdd-0.8.0-x86_64-unknown-linux-musl.tar.gz 2962f4e4ca67b56c83b4be1e576512db67e0d58f950636945f5bdd7bae57efe6
https://github.com/truehdd/truehdd/archive/refs/tags/0.8.0.tar.gz a2a1f778ded4365995ab04acc7d6e04eaf5bee56aac71eef7f74b30972b18570 truehdd-0.8.0.tar.gz
"
binary_sources="truehdd-0.8.0-x86_64-unknown-linux-musl.tar.gz"

build() {
    unpack truehdd-0.8.0-x86_64-unknown-linux-musl.tar.gz
    install -D truehdd $DESTDIR$PREFIX/bin/truehdd
    unpack truehdd-0.8.0.tar.gz
    stage_license truehdd-0.8.0/LICENSE
    # the attribution notices that the Apache License asks to pass on, older releases lack them
    if [ -f truehdd-0.8.0/NOTICE ]; then
        stage_license truehdd-0.8.0/NOTICE
    fi
}

bundle() {
    apps_install Audio/truehdd bin/truehdd
}
