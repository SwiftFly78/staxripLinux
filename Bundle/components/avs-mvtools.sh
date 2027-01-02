version=2.7.50 # renovate: datasource=github-tags depName=pinterf/mvtools
packages="
mvtools2 avs
DePan avs
DePanEstimate avs
"
depends="avisynthplus"
sources="
git https://github.com/pinterf/mvtools.git e14a4ff9ce7d00e8259bc07d9667b0ea33c2b21f
"

build() {
    unpack mvtools-e14a4ff9ce7d.tar
    cd mvtools-e14a4ff9ce7d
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
