# the Rust toolchain and cargo-c for the components written in Rust, only used to build them, the standard
# library of Rust is linked into their libraries
version=1.100.1 # renovate: datasource=github-tags depName=rust-lang/rust
cargo_c_version=0.10.28 # renovate: datasource=github-releases depName=lu-zero/cargo-c extractVersion=^v(?<version>.+)$ source=4
sources="
https://static.rust-lang.org/dist/rustc-1.100.1-x86_64-unknown-linux-gnu.tar.xz e8e8f0a79da23a7526aea34f2da59e96ea8f51e4ef5e5a3831f71f41e63a495e
https://static.rust-lang.org/dist/cargo-1.100.1-x86_64-unknown-linux-gnu.tar.xz f0a81f7ea2e3238e85fadb3b9f5bc03111ed368697a04dd350567f6ed836d638
https://static.rust-lang.org/dist/rust-std-1.100.1-x86_64-unknown-linux-gnu.tar.xz 27c6ff8ce7d6a968dc98c74e0c214a92a1e7b61d7c2b027189040bc649a4bdc1
https://github.com/lu-zero/cargo-c/releases/download/v0.10.28/cargo-c-x86_64-unknown-linux-musl.tar.gz debde8114216946e3f48cd8ec0c92e79734ec728baacd73e99d2889b56f18b3b
"
binary_sources="rustc-1.100.1-x86_64-unknown-linux-gnu.tar.xz cargo-1.100.1-x86_64-unknown-linux-gnu.tar.xz
rust-std-1.100.1-x86_64-unknown-linux-gnu.tar.xz cargo-c-x86_64-unknown-linux-musl.tar.gz"

build() {
    local c
    for c in rustc cargo rust-std; do
        unpack $c-1.100.1-x86_64-unknown-linux-gnu.tar.xz
        $c-1.100.1-x86_64-unknown-linux-gnu/install.sh --prefix=$PREFIX/rust --destdir=$DESTDIR --disable-ldconfig
    done

    unpack cargo-c-x86_64-unknown-linux-musl.tar.gz
    install -t $DESTDIR$PREFIX/rust/bin cargo-capi cargo-cbuild cargo-cinstall cargo-ctest
    stage_license rustc-1.100.1-x86_64-unknown-linux-gnu/LICENSE-APACHE rustc-1.100.1-x86_64-unknown-linux-gnu/LICENSE-MIT \
        rustc-1.100.1-x86_64-unknown-linux-gnu/COPYRIGHT
}
