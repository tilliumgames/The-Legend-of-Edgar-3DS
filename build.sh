#!/bin/sh
# One-command build with Docker (Linux / macOS / Windows WSL)
docker run --rm -v "$PWD":/project -w /project devkitpro/devkitarm sh -c \
 "apt-get update -qq && apt-get install -y -qq wget unzip make cmake git gettext pkg-config && \
  dkp-pacman -Sy --noconfirm --needed 3ds-dev 3ds-cmake 3ds-pkg-config 3ds-freetype 3ds-zlib 3ds-libpng && \
  sh tools/build-sdl-libs.sh && sh tools/get-tools.sh && \
  make -f makefile.3ds cia && make -f makefile.3ds && make -f makefile.3ds locale"
