# Instructions

## Overview

I need a QEMU emulator for `arm64` / `aarch64` servers running Debian
13 `trixie`. It will be used for device-independent software
development, so a bit-for-bit emulation isn't necessary for the I/O
devices, but the emulator should come as close as possible to the CPU.

Store all artifacts in this directory. I'll set up the `.gitignore`
file and other version control information after things are working and
reviewed.

## Emulated system specifications

- Host: `x86_64` running Linux. I do not need any other hosts. Both
`qemu-system` and `qemu-user` are installed.
- Guest RAM: specified at run time, at least 512 MiB.
- Guest CPU: quad-core Arm Cortex A53, frequency specified at run time.
- Display: I need a virtual display on my host computer. It must be at
least 1280x720.
- Recording: I need to be able to record video and audio from the guest
with OBS Studio on the host.
- Networking: the emulated system needs to be able to access the
internet for Debian updates and browsing. It also needs an IP address
I can access from the host for SSH. Multiple emulated network cards
for these purposes are preferred; I'd like to be able to easily disable
the internet access at times without losing SSH access.
- Disk space: 32 GB or greater.
- Operating system: Debian 13 `trixie` configured as an SSH server. I
will install everything else from the internet.

## Operation

- I need the following `bash` scripts:
    1. A script to build and provision a guest machine with a specified
       disk size. A Debian install ISO is available via the symlink
       `./debian-13.8.0-arm64-netinst.iso`.
    2. A script to clone a base system to a new guest with identical
       hardware and installed software.
- I need to be able to take snapshots of a guest machine and to be able
  to roll back to a snapshot.
