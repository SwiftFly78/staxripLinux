version=0.4.42 # renovate: datasource=github-tags depName=MediaArea/ZenLib extractVersion=^v(?<version>.+)$
sources="
https://mediaarea.net/download/source/libzen/0.4.42/libzen_0.4.42.tar.bz2 caff4795598ee84004909ffbb4cf8870c9d0858ce8d94400917447ae865442d1
"

build() {
    unpack libzen_0.4.42.tar.bz2
    cd ZenLib/Project/CMake
    # CMake 4 refuses its minimum version 3.1, its master already requires 3.5
    cmake_build -DBUILD_SHARED_LIBS=ON -DCMAKE_POLICY_VERSION_MINIMUM=3.5
    stage_license ../../License.txt
}
