# for the encoders of rigaya, the Vulkan headers of Ubuntu 22.04 lack the video queues, the Vulkan loader comes
# from the system
version=1.4.371 # renovate: datasource=github-tags depName=KhronosGroup/Vulkan-Headers extractVersion=^v(?<version>.+)$
sources="
git https://github.com/KhronosGroup/Vulkan-Headers.git 27673755cc88467e5d201001df7152475275a97f
"

build() {
    unpack Vulkan-Headers-27673755cc88.tar
    cd Vulkan-Headers-27673755cc88
    cmake_build
    stage_license LICENSE.md
}
