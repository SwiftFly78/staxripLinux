version=5.5.5 # renovate: datasource=github-tags depName=tesseract-ocr/tesseract
packages=Tesseract
depends="leptonica"
sources="
https://github.com/tesseract-ocr/tesseract/archive/refs/tags/5.5.5.tar.gz b02cf6f37cfc95be5bf7e4b2d39e51997b1ac41f7beb4e2bd16777bb67561c79 tesseract-5.5.5.tar.gz
"

build() {
    unpack tesseract-5.5.5.tar.gz
    cd tesseract-5.5.5
    cmake_build -DBUILD_SHARED_LIBS=OFF -DBUILD_TRAINING_TOOLS=OFF -DBUILD_TESTS=OFF -DDISABLE_CURL=ON \
        -DDISABLE_ARCHIVE=ON -DGRAPHICS_DISABLED=ON -DOPENMP_BUILD=OFF -DENABLE_NATIVE=OFF
    stage_license LICENSE
}

bundle() {
    apps_install Subtitles/Tesseract bin/tesseract
}
