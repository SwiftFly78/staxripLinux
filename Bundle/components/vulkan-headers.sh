# for the encoders of rigaya, the Vulkan headers of Ubuntu 22.04 lack the video queues, the Vulkan loader comes
# from the system
version=1.4.370 # renovate: datasource=github-tags depName=KhronosGroup/Vulkan-Headers extractVersion=^v(?<version>.+)$
sources="
git https://github.com/KhronosGroup/Vulkan-Headers.git ca4ece43971296ea761ab4d80425b2bdc142db71
"

build() {
    unpack Vulkan-Headers-ca4ece439712.tar
    cd Vulkan-Headers-ca4ece439712
    cmake_build
    stage_license LICENSE.md
}
