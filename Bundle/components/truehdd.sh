# the static build of the release, the sources contain the source code of the same release
version=0.7.1 # renovate: datasource=github-releases depName=truehdd/truehdd
packages="Truehdd"
sources="
https://github.com/truehdd/truehdd/releases/download/0.7.1/truehdd-0.7.1-x86_64-unknown-linux-musl.tar.gz c3a69f3df5dfef6ddf41c2129fe662ccad455b6802088651e027ee1a50a3177b
https://github.com/truehdd/truehdd/archive/refs/tags/0.7.1.tar.gz 9042b60214dc572b64e3b93cb99e2fe9a33bf08a950417a8f1eca41c402306fb truehdd-0.7.1.tar.gz
"
binary_sources="truehdd-0.7.1-x86_64-unknown-linux-musl.tar.gz"

build() {
    unpack truehdd-0.7.1-x86_64-unknown-linux-musl.tar.gz
    install -D truehdd $DESTDIR$PREFIX/bin/truehdd
    unpack truehdd-0.7.1.tar.gz
    stage_license truehdd-0.7.1/LICENSE
    # the attribution notices that the Apache License asks to pass on, older releases lack them
    if [ -f truehdd-0.7.1/NOTICE ]; then
        stage_license truehdd-0.7.1/NOTICE
    fi
}

bundle() {
    apps_install Audio/truehdd bin/truehdd
}
