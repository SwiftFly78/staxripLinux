# A desktop-like Ubuntu 22.04, the oldest system the full AppImage supports, without any of the bundled tools, so
# missing libraries show up. xdotool confirms the changelog dialog of the first start, xwd takes screenshots, Mesa
# provides the OpenGL Subtitle Edit needs. The frames suite runs in the image of Dockerfile.gpu.
FROM ubuntu:22.04@sha256:b000e69a50ff940390233025e7a337fb8469b509e2334fa4d018ac30f3e18cdb
ENV DEBIAN_FRONTEND=noninteractive LANG=C.UTF-8
RUN apt-get update \
    && apt-get install -y libgtk-3-0 libicu70 libxkbcommon-x11-0 libegl1 libgl1-mesa-dri xvfb xauth \
        fonts-dejavu-core xdotool x11-apps \
    && rm -rf /var/lib/apt/lists/*
