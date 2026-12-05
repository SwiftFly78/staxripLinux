# for the encoders of rigaya, the Vulkan headers of Ubuntu 22.04 lack the video queues, the Vulkan loader comes
# from the system
version=1.4.369 # renovate: datasource=github-tags depName=KhronosGroup/Vulkan-Headers extractVersion=^v(?<version>.+)$
sources="
git https://github.com/KhronosGroup/Vulkan-Headers.git d277a0a3cda9c682708c93279f0c72cd6b0ae3f3
"

build() {
    unpack Vulkan-Headers-d277a0a3cda9.tar
    cd Vulkan-Headers-d277a0a3cda9
    cmake_build
    stage_license LICENSE.md
}
