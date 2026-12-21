#!/bin/sh
# Builds SDL2 + SDL2_image + SDL2_mixer + SDL2_ttf for the 3DS and installs them
# into devkitPro's 3DS portlibs folder. Needs: cmake, git, devkitARM, 3ds-cmake, 3ds-freetype.
set -e
export DEVKITPRO=${DEVKITPRO:-/opt/devkitpro}
export DEVKITARM=${DEVKITARM:-$DEVKITPRO/devkitARM}
PREFIX=$DEVKITPRO/portlibs/3ds
TC=$DEVKITPRO/cmake/3DS.cmake
W=${TMPDIR:-/tmp}/sdl3ds
rm -rf "$W" && mkdir -p "$W" && cd "$W"

build() {  # name tag repo extra-cmake-args...
  name=$1; tag=$2; repo=$3; shift 3
  git clone --depth 1 --branch "$tag" "https://github.com/libsdl-org/$repo.git" "$name"
  cmake -S "$name" -B "build-$name" -DCMAKE_TOOLCHAIN_FILE="$TC" -DCMAKE_BUILD_TYPE=Release \
        -DCMAKE_INSTALL_PREFIX="$PREFIX" -DBUILD_SHARED_LIBS=OFF "$@"
  cmake --build "build-$name" -j"$(nproc)"
  cmake --install "build-$name"
}

build SDL release-2.30.9 SDL -DSDL_SHARED=OFF -DSDL_STATIC=ON -DSDL_TESTS=OFF

build SDL_image release-2.8.4 SDL_image -DSDL2IMAGE_SAMPLES=OFF -DSDL2IMAGE_VENDORED=OFF \
  -DSDL2IMAGE_BACKEND_STB=ON -DSDL2IMAGE_AVIF=OFF -DSDL2IMAGE_JXL=OFF -DSDL2IMAGE_TIF=OFF \
  -DSDL2IMAGE_WEBP=OFF -DSDL2IMAGE_DEPS_SHARED=OFF -DSDL2_DIR="$PREFIX/lib/cmake/SDL2"

build SDL_mixer release-2.8.0 SDL_mixer -DSDL2MIXER_SAMPLES=OFF -DSDL2MIXER_VENDORED=OFF \
  -DSDL2MIXER_VORBIS=STB -DSDL2MIXER_FLAC=OFF -DSDL2MIXER_MOD=OFF -DSDL2MIXER_MIDI=OFF \
  -DSDL2MIXER_OPUS=OFF -DSDL2MIXER_WAVPACK=OFF -DSDL2MIXER_DEPS_SHARED=OFF -DSDL2_DIR="$PREFIX/lib/cmake/SDL2"

build SDL_ttf release-2.22.0 SDL_ttf -DSDL2TTF_SAMPLES=OFF -DSDL2TTF_VENDORED=OFF \
  -DSDL2TTF_HARFBUZZ=OFF -DSDL2_DIR="$PREFIX/lib/cmake/SDL2"
echo "SDL libs ready"
