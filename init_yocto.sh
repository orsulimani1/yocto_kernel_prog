#!/bin/bash
# init_yocto.sh

set -e

# Initialize Yocto environment
source poky/oe-init-build-env build

# Add custom layer if not already added
if ! bitbake-layers show-layers | grep -q meta-kernel-workshop; then
    bitbake-layers add-layer ../meta-kernel-workshop
fi

echo "Yocto environment initialized"
echo "Run: bitbake virtual/kernel"