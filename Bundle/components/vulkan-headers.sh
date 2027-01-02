# for the encoders of rigaya, the Vulkan headers of Ubuntu 22.04 lack the video queues, the Vulkan loader comes
# from the system
version=1.4.372 # renovate: datasource=github-tags depName=KhronosGroup/Vulkan-Headers extractVersion=^v(?<version>.+)$
sources="
git https://github.com/KhronosGroup/Vulkan-Headers.git b32b336a4e540ca06c830c48deee337b6f5bca20
"

build() {
    unpack Vulkan-Headers-b32b336a4e54.tar
    cd Vulkan-Headers-b32b336a4e54
    cmake_build
    stage_license LICENSE.md
}
