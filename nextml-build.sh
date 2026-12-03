#!/bin/bash
# Build opencv-python-headless 4.14.0.94+ffmpeg9.1 (manylinux2014, x86_64)
# exactly as published on nextml's index. Needs Docker; about an hour.
set -e
cd "$(dirname "$0")"
git submodule update --init opencv multibuild

# The build image: upstream's manylinux2014 image with FFmpeg 9.1. CentOS 7's
# yum is extremely slow under Docker's default open-file limit.
DOCKER_IMAGE=opencv-python-manylinux2014-x86-64:ffmpeg9.1
DOCKER_BUILDKIT=1 docker build --ulimit nofile=1024:1024 \
    -f docker/manylinux2014/Dockerfile_x86_64 -t "$DOCKER_IMAGE" docker/manylinux2014

# multibuild always pulls the build image; use the local one when present
sed -i 's|^    retry docker pull \$docker_image$|    docker image inspect $docker_image >/dev/null 2>\&1 \|\| retry docker pull $docker_image|' \
    multibuild/travis_linux_steps.sh

export REPO_DIR=. PROJECT_SPEC=opencv-python MB_PYTHON_VERSION=3.9 TRAVIS_PYTHON_VERSION=3.9 \
    MB_ML_VER=2014 TRAVIS_BUILD_DIR=$PWD CONFIG_PATH=travis_config.sh DOCKER_IMAGE \
    USE_CCACHE=0 UNICODE_WIDTH=32 PLAT=x86_64 SDIST=0 ENABLE_HEADLESS=1 ENABLE_CONTRIB=0 \
    ENABLE_ROLLING= TRAVIS_OS_NAME=linux
source scripts/build.sh
ls -l wheelhouse/
