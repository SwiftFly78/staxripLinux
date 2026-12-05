version=2.7.49 # renovate: datasource=github-tags depName=pinterf/mvtools
packages="
mvtools2 avs
DePan avs
DePanEstimate avs
"
depends="avisynthplus"
sources="
git https://github.com/pinterf/mvtools.git 2a699ae23b4124bb743777600efa4b7ab427e19f
"

build() {
    unpack mvtools-2a699ae23b41.tar
    cd mvtools-2a699ae23b41
    # mvtools2 runs FFTW with one thread, DePanEstimate with fft_threads
    keep_fftw_loaded DePanEstimate/fftwlite.h
    cmake_plugin
    plugin_install 'libmvtools2*.so*' Plugins/AVS/mvtools2 libmvtools2.so
    plugin_install 'libdepan.so*' Plugins/AVS/MVTools2 libDePan.so
    plugin_install 'libdepanestimate*.so*' Plugins/AVS/MVTools2 libDePanEstimate.so
    stage_license_files
}

bundle() {
    plugin_bundle Plugins/AVS/mvtools2 Plugins/AVS/MVTools2
}
