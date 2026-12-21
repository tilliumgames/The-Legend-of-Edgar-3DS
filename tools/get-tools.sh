#!/bin/sh
# Downloads makerom + bannertool (Linux x86_64) into tools/bin
set -e
mkdir -p tools/bin && cd tools/bin
wget https://github.com/3DSGuy/Project_CTR/releases/download/makerom-v0.18/makerom-v0.18-ubuntu_x86_64.zip -O makerom.zip
unzip -o makerom.zip makerom
wget https://github.com/diasurgical/bannertool/releases/download/1.2.0/bannertool.zip -O bannertool.zip
unzip -o -j bannertool.zip linux-x86_64/bannertool
chmod +x makerom bannertool
echo "tools ready"
