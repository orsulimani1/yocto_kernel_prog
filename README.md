# yocto_kernel_prog# Yocto Kernel Programming Workshop

Workshop for learning kernel module development using Yocto Project.

## Prerequisites

### System Requirements
- **85 GB** of free disk space minimum
- **8+ GB RAM** (16+ GB recommended)
- **4+ CPU cores** (8+ cores recommended)
- Supported Linux distribution:
  - Ubuntu 22.04/24.04 LTS
  - Fedora 39/40/41
  - Debian 11/12
  - CentOS Stream 9
  - OpenSUSE Leap 15.5/15.6

**Note**: WSL on Windows does not support Yocto. Use a Linux VM instead.

### Required Tools
- Git 1.8.3.1 or greater
- tar 1.27 or greater  
- Python 3.8.0 or greater

### Package Installation

**Ubuntu/Debian:**
```bash
sudo apt update
sudo apt install -y gawk wget git diffstat unzip texinfo gcc build-essential \
    chrpath socat cpio python3 python3-pip python3-pexpect xz-utils \
    debianutils iputils-ping python3-git python3-jinja2 python3-subunit \
    zstd liblz4-tool file locales libacl1

sudo locale-gen en_US.UTF-8
```

**Fedora/CentOS/RHEL:**
```bash
sudo dnf install -y gawk make wget tar bzip2 gzip python3 unzip perl patch \
    diffutils diffstat git cpp gcc gcc-c++ glibc-devel texinfo chrpath \
    ccache perl-Data-Dumper perl-Text-ParseWords perl-Thread-Queue \
    python3-pip xz which rpcgen zstd lz4 file glibc-langpack-en libacl
```

## Setup Instructions

### 1. Clone Repository
```bash
git clone --recursive https://github.com/your-repo/yocto-kernel-workshop.git
cd yocto-kernel-workshop
```

### 2. Initialize Submodules (if not using --recursive)
```bash
git submodule update --init --recursive
```

### 3. Initialize Yocto Environment
```bash
source ./init_yocto.sh
```

### 4. Build Minimal Image
```bash
bitbake core-image-minimal
```

**Note**: Initial build takes 1-3 hours depending on system performance.

## Running QEMU

### ARM64 Testing
```bash
runqemu qemuarm64 core-image-minimal nographic
```

### With Graphics (optional)
```bash
runqemu qemuarm64 core-image-minimal
```

## Testing Kernel Modules

### In QEMU Environment
```bash
# Check available modules
lsmod

# Load/unload modules
modprobe hello-module
rmmod hello-module

# View module info
modinfo hello-module

# Check kernel logs
dmesg | tail -10
```

### Module Development Workflow
```bash
# Build specific module
bitbake hello-module

# Clean module
bitbake -c clean hello-module

# Add module to image
echo 'IMAGE_INSTALL:append = " hello-module"' >> conf/local.conf
bitbake core-image-minimal
```

## Workshop Structure

```
yocto-kernel-workshop/
├── poky/                    # Yocto Project (submodule)
├── meta-kernel-workshop/    # Custom layer for workshop
│   ├── recipes-kernel/     # Kernel module recipes
│   └── conf/              # Layer configuration
├── build/                  # Build directory
├── init_yocto.sh          # Environment setup script
└── README.md              # This file
```

## Common Commands

```bash
# List layers
bitbake-layers show-layers

# Build kernel only
bitbake virtual/kernel

# Clean everything
bitbake -c cleanall core-image-minimal

# Check kernel config
bitbake -c menuconfig virtual/kernel

# Build with specific machine
MACHINE=qemux86-64 bitbake core-image-minimal
```

## Troubleshooting

### Build Failures
```bash
# Clean corrupted downloads
rm -rf downloads/*

# Use buildtools if host tools cause issues
wget https://downloads.yoctoproject.org/releases/yocto/yocto-5.0.11/buildtools/x86_64-buildtools-extended-nativesdk-standalone-5.0.11.sh
chmod +x x86_64-buildtools-extended-nativesdk-standalone-5.0.11.sh
sudo ./x86_64-buildtools-extended-nativesdk-standalone-5.0.11.sh -d /opt/yocto-buildtools
source /opt/yocto-buildtools/environment-setup-x86_64-pokysdk-linux
```

### Disk Space Issues
```bash
# Clean build artifacts but keep downloads
rm -rf tmp/ sstate-cache/

# Monitor disk usage
du -h . | sort -h | tail -10
```

## Resources

- [Yocto Project Documentation](https://docs.yoctoproject.org/)
- [Linux Kernel Documentation](https://kernel.org/doc/)
- [Workshop Slides](./workshop-slides.md)

## License

This workshop is licensed under MIT. See LICENSE file for details.