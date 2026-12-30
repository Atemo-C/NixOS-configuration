![Screenshot of my main workstation running this NixOS configuration](./Desktop.webp)
Wallpaper by **Mikael Gustafsson**.

---

<h1 align="center">Atemo's NixOS configuration</h1>
<p align="center"><img src="https://deltarune.wiki/images/Ralsei_battle_pirouette.gif" alt="GIF of Ralsei from DELTARUNE doing a cute pirouette."></p>
<h4 align="center">An opinionated NixOS configuration that does not piss me off</h4>

---

# Introduction
## What this configuration is
This is my NixOS configuration. It is the successor to my old and rather terrible (but not first) NixOS configuration, which can still be found at the link below for archival purposes. \
https://github.com/Atemo-C/OLD-NixOS-Configuration

It builds a common Niri + Noctalia desktop experience, which is shared across multiple hosts. Host-specific modules, such as hardware configurations and certain package groups to install, reside in each host's own directory, whilst the shared desktop experience is imported in the [`global-modules.nix`](./global-modules.nix) module.

It is a single-user system for general personal computing, targeting somewhat modern x86_64 CPUs (what do you mean, 2009 is not modern?). It is made for myself, and whilst it is not suited to most other people, everyone is free to take inspiration from this configuration. Using it as-is for yourself is not recommended.

## NixOS components
### NixOS channel
This configuration is made to be run with the `nixos-unstable-small` channel, though it can be used with the `nixos-unstable` channel if holding commits from this repository by about a week at a time.

The usage of the `nixos-unstable-small` channel makes this configuration unsuitable for weaker hardware, notably towards computers with a weak CPU and less than 8 GB of RAM. This can be alleviated, in parts, by:
- Using the `nixos-unstable` channel instead, to avoid more software compilation
- Replacing most graphical programs with Flatpaks or AppImages
- Building the NixOS configuration from a more powerful remote builder
- Having a local Nix binary cache with a more powerful host that has already built everything
	(Both of the above options are life saviors for weaker hardware)
- Having a large and fast swap space available
- Limiting the number of builds and CPU cores used by said builds with the `nix.settings.cores` and `nix.settings.max-jobs` settings
- Having `zram` swap configured to fit your hardware optimally.

I use this configuration on weaker hardware than what I have listed, so, it is definitely possible, though the experience might not be very pleasant during NixOS rebuilds. Trust me, I wish it would be lighter as well.

### Disko
Since NixOS does not yet have a built-in way to declaratively partition and format the storage device(s) where NixOS is installed onto, I use `disko`. This is, as of now, the only external tool I use in NixOS. \
https://github.com/nix-community/disko

### Nix Flakes, Home Manager, etc.
I do not use any of them. One can easily argue that they could make great parts of this configuration better, and if that is the case, that is great. But I find working in a 'standard' NixOS environment a lot more pleasant, if not a bit more tedious at times. But I enjoy it greatly, and at the end of the day, a computing experience I enjoy is quite important to me. This is also one of the reasons I like tightly integrated operating systems like Haiku.

### Other packaging formats.
Flatpaks and AppImage support can easily be added with:
- `services.flatpak.enable = true;` and enabling a relevant XDG portal
- `programs.appimage.enable = true; programs.appimage.binfmt = true;`

I try to avoid them as much as I can. Nix promises many great things for packages, so, ideally, they have to work, and work great. If there happens to be a problem with a Nix package, my first instinct is to find the solution and fix it; Only if I cannot do that do I temporarily use something like an AppImage.

## Desktop components
### Boot loader
Limine is the bootloader. It is the nicest complete bootloader I have come across yet, and I really enjoy it. \
https://limine-bootloader.org

### Display/Login manager
Noctalia Greeter is the display manager. It integrates with the Noctalia desktop shell and the Luciole file manager, and is thus a natural fit. \
https://github.com/noctalia-dev/noctalia-greeter

### Wayland compositor
Niri is the Wayland compositor. It is relatively lightweight, snappy, easy, full-featured, and the scrollable-tiling model is too enjoyable to live without. In addition, I also use the Oniri program, which automatically maximizes a window when it is the only one present on a workspace. I package Oniri myself as a standard Nix package in this configuration. \
However, note that Niri may not work on very old computers that do not support more "modern" GL features. For example, this is the case for my old ThinkPad L510, which can start Niri but no longer render it. \
https://github.com/niri-wm/niri \
https://github.com/Antiz96/oniri \
[`desktop/niri/packages/oniri.nix`](./desktop/niri/packages/oniri.nix)

### Desktop shell
Noctalia is the desktop shell. It integrates with the Noctalia Greeter and the Luciole file manager, and is thus a natural fit. Despite being very full-featured and pleasant to use, it usually runs with a footprint of under 180 MB of RAM, and lower still on more constrained hardware, being considerably lighter and snappier than many Quickshell-based alternatives I have tried.

### Other notable component
All other important elements are present within the configuration, but here are a few ones I can think of that may have some importance:
- Default web browser: LibreWolf (https://librewolf.net)
- Default text editor: Micro (https://micro-editor.github.io)
- User shell: FISH (https://fishshell.com) (the system shell remains BASH)
- Terminal emulator: Foot (https://codeberg.org/dnkl/foot)
- File manager: Luciole (https://github.com/noctalia-dev/luciole)

# Features, resources, and help
## Features not yet implemented or tested
Including but *not limited to*:
- Various accessibility features (I have no one with accessibility needs to properly test things with)
- Touchscreen support (I have no touchscreen-capable device)
- Remote desktop support
- NVIDIA GPUs
	Note for NVIDIA: I used to have a GTX 1660 SUPER, and have built proprietary driver support for it in this configuration. I even have extended tweaks like working 3D acceleration for libvirt + Virt-Manager with the proprietary drivers, and other tweaks. However, as I no longer have it, the provided NVIDIA module is best-effort.

### Hardware, time, and money
Some of these could be solved with more time, but most importantly more hardware. If you have relevant hardware and want to suggest improvements, please feel free to do so. If you have relevant hardware and wish to send it to me, or send monetary support to let me acquire it, feel free to contact me on Matrix at `@atemo:matrix.org`. Thank you!

A list of hardware that would be nice to have:
- An NVIDIA GPU of the Turing generation or later (1630 and above)
- A touchscreen-capable display with Linux drivers already in the Kernel, that can be plugged in via DisplayPort or HDMI
- A 1440p or 4K monitor for accurate scaling testing, that can be plugged in via DisplayPort or HDMI
- A good-condition CRT monitor (+ relevant adapters) for accurate retro and low-resolution testing
- Hardware upgrades to make my life less miserable (most important on weaker machines):
	- 2×16 GB of DDR5 6000 MHz desktop RAM (R7 PC upgrade, notably Kingston KF560C30-16)
	- 2×4 GB of DDR4 laptop RAM (HP 250 G6 laptop upgrade)
	- 2×4 GB of DDR3 desktop RAM (Dell OptiPlex 380 upgrade)
	- 2×2 GB of PC3-8500 1066 MHz RAM (ThinkPad L510 upgrade)
	- Extremely low power (no external power connector), low-profile AMD GPU with modern drivers (Dell OptiPlex 380 upgrade to replace the completely fried integrated Intel graphics)
	- 3× 2.5" SATA SSD (HP 250 G6, Dell OptiPlex 380, and ThinkPad L510 upgrade)

## Some helpful NixOS resources
Help is available in:
- The configuration.nix(5) man page
- The on-device manual by running `nixos-help`
- The online manual at https://nixos.org/manual/nixos/unstable/index.html
- The NixOS Wiki at https://wiki.nixos.org
- The Nix.dev documentation for the nix ecosystem at https://nix.dev

A searchable list of available packages can be found here: \
https://search.nixos.org/packages?channel=unstable

A searchable list of available options can be found here: \
https://search.nixos.org/options?channel=unstable

Niri's documentation can be found here: \
https://niri-wm.github.io/niri/index.html

Documentation for the Noctalia ecosystem can be found here: \
https://docs.noctalia.dev/

## Installation
Clean and correct installation instructions will be updated and added here at a later date. They will be more of a reminder for me than a guide for you. \
The previous instructions are still here, but **they are outdated**! (Only very slightly, though.) \

<details>
<summary>If you want to see them for now, you can click here.</summary>

## Assumptions
It is assumed, for these installation instructions, that you:
- Are familiar with Linux and NixOS, or have at least used the latter once.
- Are comfortable working in the command-line.
- Are currently already running a Linux distribution of some kind.
- Have a stable power source and networking.
- Have configured your computer's firmware to boot and install NixOS properly.
- Have read and acknowledged everything this README has to offer.
- Have read over and personalized the installation instructions below **before** proceeding with the installation.
- Are silly enough to actually use it as-is instead of just taking inspiration for some reason.

Note that, when this configuration will be cloned in the `/etc/nixos/` directory, it will not be suitable for pushing changes with Git. This, of course, can easily be changed, but I prefer having a separate directory locally for that purpose, and it also lets me have a clean backup of the latest version of the files if I ever break something and am offline.

## Creating a bootable NixOS medium.
### Acquiring NixOS
Since this configuration is based on the `nixos-unstable-small` channel, it is highly recommended to download the latest `nixos-unstable` ISO image.
- [Graphical ISO](https://channels.nixos.org/nixos-unstable/latest-nixos-graphical-x86_64-linux.iso)
- [Graphical ISO's SHA-256](https://channels.nixos.org/nixos-unstable/latest-nixos-graphical-x86_64-linux.iso.sha256)
- [Minimal ISO](https://channels.nixos.org/nixos-unstable/latest-nixos-minimal-x86_64-linux.iso)
- [Minimal ISO's SHA-256](https://channels.nixos.org/nixos-unstable/latest-nixos-minimal-x86_64-linux.iso.sha256)

Always verify your ISOs with the provided 256-bit hash.

### Writing the ISO
The NixOS ISO is too big to fit on a CD or smaller. As such, a DVD or any removable and bootable storage device with above 4 GB of storage is necessary. For this installation's instructions, I will be using a USB flash drive. \
**All data on this device will be erased!**

1. Plug the USB flash drive into your current Linux computer.
2. Run the `lsblk` command to identify your the desired drive to write the ISO onto.
```
NAME                    MAJ:MIN RM   SIZE RO TYPE  MOUNTPOINTS
sda                       8:112  1  28,7G  0 disk
└─sda1                    8:113  1  28,7G  0 part
nvme0n1                 259:0    0 931,5G  0 disk
…
```
Here, `sda` is the flash drive I want.
3. Write the ISO file to the desired drive with the following command as a superuser:
```shell
dd bs=4M conv=fsync oflag=direct status=progress if=latest-nixos-graphical-x86_64-linux.iso of=/dev/sda
```
- Replace `latest-nixos-graphical-x86_64-linux.iso` with the appropriate file name
- Replace `sda` with the appropriate device
4. Once done, unplug the flash drive from this computer, and plug it in the computer you want to install NixOS onto. If it is the same computer, leave it plugged in.

## Pre-installation
### Booting
1. If not already done, insert the newly created installation media into your computer, and start it. If your computer does not automatically boot to it, refer to your BIOS' settings and your motherboard or laptop manufacturer's documentation on how to access it or the boot device list.
2. Once booted, the first thing you want to ensure is that your keyboard layout is the correct one. If you have booted with a graphical ISO, go to the graphical settings to configure it. If you have booted in a TTY, you can use the `loadkeys` command to select the desired keyboard layout, e.g. with `loadkeys us-intl` or `loadkeys fr-latin9`.
3. The only remaining thing to do is to have a stable network. In a graphical ISO, you can go into the settings to configure your WiFi. In a TTY, you can use the `nmtui` utility to connect to a WiFi network. You can also share your phone's network via USB, though it is most reliable on Android devices. If you have Ethernet, you should generally not have to worry about any of that, for it should be configured automatically.
4. Install Disko in the live environment:
```shell
nix-env -iA nixos.disko
```
5. Optionally, install the text editor of your choice. I use Micro.
```shell
nix-env -iA nixos.micro
```

### Partitioning
Manual partitioning, formatting, etc is an option; But here, I prefer to use Disko. Declarative disk management simply fits so much better within NixOS.

My partition layout is simple, encrypted, and oriented towards a single-drive installation, though this can of course be easily adapted if there is a need to split up some parts of the system across different storage devices. It consists of:
- 2 MB partition for legacy BIOS support
- 1 GB boot/ESP partition
- X GB encrypted swap volume, usually the size of my RAM or half of it if I have lots of RAM
- The remaining as an encrypted btrfs volume, with the following subvolumes:
	- `@` (`/`), with `zstd:3` compression.
	- `@home` (`/home`), with `zstd:3` compression.
	- `@nix` (`/nix`), with `zstd:3` compression and `noatime`.

1. Enter a shell as root with `sudo -i`. **All** actions from now on are to be done within this root environment.
2. Run the `lsblk -o NAME,SIZE,MODEL,ID` to locate the storage device you wish to install NixOS onto, and copy its ID as well. If no ID is available (e.g. in certain virtual machine environments), you can fallback to the `/dev/...` name instead, though this is not ideal.
3. With your text editor of choice, create and open the **`disko.nix`** module.
```shell
<editor> disko.nix
```
4. In it, put your disko configuration. This is compatible with both legacy BIOS and UEFI systems.
The only things that need to be changed are:
- The `device`, which should be, ideally, your drive's ID.
- Both `allowDiscards` options, depending on whether you are installing on an SSD or not.
- The swap size, and whether you want it to support hibernation.
- Removing/modifying the hardware encryption USB key settings, as these are very much specific to me and my machines. Though, if you are interested, there is a comment at the end of this module explaining how to create such a hardware encryption USB key.
```nix
{ disko.devices.disk.main = {
	type = "disk";

	# Device to format and partition.
	# Prefer a stable identifier when possible, instead of something like `/dev/sda`.
	device = "/dev/disk/by-id/nvme-SAM_ALTMAN-GIVE_ME_BACK_MY_RAM";

	content = {
		# Partition table.
		type = "gpt";

		# Partition layout.
		partitions = {
			# 2 MB partition for legacy BIOS-only systems.
			bios = {
				size = "2M";
				type = "EF02";
			};

			# 1GB fat32 boot/ESP partition.
			esp = {
				size = "1G";
				type = "EF00";
				content = {
					type = "filesystem";
					format = "vfat";
					mountpoint = "/boot";
					mountOptions = [ "umask=077" ];
				};
			};

			# 8 GB encrypted swap volume.
			swap = {
				size = "8G";
				content = {
					type = "luks";
					name = "swap";
					settings = {
						# Whether to enable discard; Enable on SSDs only.
						allowDiscards = true;

						#USB flash drive as encryption key, with manual password fallback.
						# If you use one, keep it very well-hidden, and only use it when safe to.
						keyFileSize = 4096;
						keyFile = "/dev/disk/by-id/usb-Generic_Flash_Disk_94A5D05A-0:0";
						keyFileTimeout = 10;
					};

					# Define the type as swap and enable hibernation support.
					content = {
						type = "swap";
						resumeDevice = true;
					};
				};
			};

			# Encrypted Btrfs volume taking the remaining storage space.
			root = {
				size = "100%";

				content = {
					type = "luks";
					name = "storage";

					settings = {
						# Whether to enable discard; Enable on SSDs only.
						allowDiscards = true;

						# USB flash drive as encryption key, with manual password fallback.
						# If you use one, keep it very well-hidden, and only use it when safe to.
						keyFileSize = 4096;
						keyFile = "/dev/disk/by-id/usb-Generic_Flash_Disk_94A5D05A-0:0";
						keyFileTimeout = 10;
					};

					# Define the type as btrfs storage.
					# ZSTD compression is used everywhere;
					# `noatime` is added for the @nix subvolume as well.
					content = {
						type = "btrfs";
						extraArgs = [ "-f" ];
						subvolumes = {
							"@" = {
								mountpoint = "/";
								mountOptions = [ "compress=zstd:3" ];
							};

							"@home" = {
								mountpoint = "/home";
								mountOptions = [ "compress=zstd:3" ];
							};

							"@nix" = {
								mountpoint = "/nix";
								mountOptions = [ "compress=zstd:3" "noatime" ];
							};
						};
					};
				};
			};
		};
	};
}; }

# Additional device encryption settings.
# All commands here must be run as root.
#
# Here is how to create a dedicated USB flash drive for
# unlocking your LUKS-encrypted system (secure it away!):
# 1. Generate a random key with `dd`, like so:
#    • dd if=/dev/random of=disk-key.key bs=4096 count=1
#
# 2. Add the key to your encrypted storage partition(s) that use the same password:
#    • cryptsetup luksAddKey /dev/your-encrypted-partition-here ./disk-key.key
#    (repeat if you have multiple encrypted partitions)
#
# 3. Write the key file to the USB flash drive (ALL data on it will be erased):
#    • dd if=disk-key.key of=/dev/your-usb-flash-drive-here
#
# 4. Add the relevant options to all of your relevant LUKS-encrypted partitions,
#    as seen either above or in other disko modules within this configuration.
```
5. Save the file and close it.
6. Run this command to apply the above disk configuration. All data will be erased on the device.
```shell
disko --mode destroy,format,mount disko.nix
```

## NixOS configuration
### Generating and cloning
1. Generate the default NixOS configuration (without partitioning) and hardware configuration file:
```shell
nixos-generate-config --no-filesystems --root /mnt
```
2. Move the hardware configuration file away:
```shell
mv -v /mnt/etc/nixos/hardware-configuration.nix ~/
```
3. Remove all files in the `/mnt/etc/nixos/` directory, as they will not be used:
```shell
rm -v /mnt/etc/nixos/*
```
4. Clone this repository to `/mnt/etc/nixos/`:
```shell
git clone https://github.com/Atemo-C/NixOS-configuration /mnt/etc/nixos
```
5. Choose a name for your computer, all in lowercase and with no special characters. This will be the named used by your computer on the network, the directory its own modules will reside in, and more. \
For this guide, I will call it `my-computer`. Replace every instance of it in this guide with your desired one.
6. Create the directory `/mnt/etc/nixos/computers/my-computer`:
```shell
mkdir -v /mnt/etc/nixos/computers/my-computer
```
7. Move the hardware configuration file to your computer's directory:
```shell
mv -v ~/hardware-configuration.nix /mnt/etc/nixos/computers/my-computer/
```
8. Move the `disko.nix` module to your computer's directory:
```shell
mv -v ~/disko.nix /mnt/etc/nixos/computers/my-computer/
```

### `gpu.nix` module
If you have an Intel GPU, you can ignore the creation of this module.

1. If you have an AMD GPU and desire AMD-specific packages, or have an NVIDIA GPU (1630 and above only), create the `gpu.nix` module and open it with your text editor:
```shell
<editor> /mnt/etc/nixos/computers/my-computer/gpu.nix
```
2. In this file, define what GPU you are using with the `hardware.activeGpu` option. It can be one of `default` (Intel/AMD/etc), `amd` (for ROCM support and AMD-specific packages), or `nvidia` (for NVIDIA GPUs, 1630 and above only). You may additionally set other GPU options if you want, like support for overclocking, or other GPU-related tools. If you only use an Intel GPU or an AMD GPU without any special need, you may simply not create this module.
```nix
# Which of the major GPU brands is used.
# This is used to guide which variant of packages should be installed.
# Can be one of `default`, `amd`, or `nvidia`.
{ ... }: { hardware.activeGpu = "amd"; }
```
3. Save the file and close it.

### `input.nix`
1. Create the `/mnt/etc/nixos/computers/my-computer/input.nix` module and open it with your text editor:
```shell
<editor> /mnt/etc/nixos/computers/my-computer/input.nix
```
2. In this file, you can set your keyboard layout configuration with `services.xserver.xkb = {};`; The important settings will be applied to other environments as well (TTY, Wayland, etc). \
Here, I will be using a US international layout with dead keys as the main layout, with a normal French layout as the secondary one.
```shell
# Keyboard layout configuration on this system.
# To see a complete list of layouts, variants, and other settings:
# • https://gist.github.com/jatcwang/ae3b7019f219b8cdc6798329108c9aee
#
# To see why this list cannot easily be seen within NixOS:
# • https://github.com/NixOS/nixpkgs/issues/254523
# • https://github.com/NixOS/nixpkgs/issues/286283
{ ... }: { services.xserver.xkb = {
	layout = "us,fr";
	variant = "intl,";
}; }
```
3. Save the file and close it.

### The main `settings.nix` module
This is the file where all relevant modules are imported, and where all other miscellaneous computer-specific settings are set. It also imports the main `configuration.nix` module, which itself imports the rest of the system.

1. Create the `/mnt/etc/nixos/computers/my-computer/settings.nix` module and open with your text editor:
```shell
<editor> /mnt/etc/nixos/computers/my-computer/settings.nix
```
2. In this file:
	- Import the previously created `input.nix` module.
	- If it exists, import the previously created `gpu.nix` module.
	- Import the main `configuration.nix` module.
	- Import the `disko.nix` module.
	- Import the `hardware-configuration.nix` module.
	- If you are on a UEFI system, let the boot variables be editable by the bootloader.
	- Set your computer's hostname as previously mentioned.
	- Add any other computer-specific configuration or module imports you may wish to have.
Note that you can see optional imports at the bottom of the `configuration.nix` module, which you can import there as well. Here is what it looks like in my case, for a simple AMD system:
```nix
{ ... }: {
	imports = [
		# The main system configuration.
		# Not importing it results in, well, no system.
		../../configuration.nix

		# The automatically-generated hardware configuration file.
		# Not importing it results in, again, no system.
		./hardware-configuration.nix

		# Disk partitioning with Disko.
		# Not importing it results in, still, no system.
		./disko.nix

		# Input devices and keyboard layout.
		./input.nix

		# GPU configuration and utilities.
		./gpu.nix
	];

	# Whether the installation process is allowed to modify EFI boot variables.
	# Once installed and working, if after an update, it fails to "install" again,
	# it should be safe to turn this option off, even if it is not ideal.
	# We love firmware bugs.
	boot.loader.efi.canTouchEfiVariables = true;

	# Name of the computer over the network.
	# For this NixOS configuration, it must be lower-case.
	networking.hostName = "my-computer";
}
```

### User name and title
1. Open the `/mnt/etc/nixos/user/settings.nix` module with your text editor:
```shell
<editor> /mnt/etc/nixos/user/settings.nix
```
2. Change the username and title to your own. You may also wish to edit which additional groups your user is added to, or whatever other user-specific changes you want.
3. Save the file and close it.

## Installation
1. Verify your changes. Verify everything, twice over, more if you need to.
2. Check the basic syntax of all modules with the following command:
```shell
find /mnt/etc/nixos -type f -name '*.nix' -exec nix-instantiate --parse-only {} +
```
Fix any syntax errors if they exist.
3. Ensure your network is still connected and working, and that your computer has a stable power source.
4. Change the NixOS channel to `nixos-unstable-small` (unless on a low-RAM or weak-CPU system) and update it:
```shell
nix-channel --add https://channels.nixos.org/nixos-unstable-small nixos
```
```shell
nix-channel --update
```
5. Install the system with the following command, replacing `my-computer` with the computer name you previously chose. If you have low RAM, use an HDD, or have a slow CPU, this installation process will take a while.
```shell
nixos-install -I nixos-config=/mnt/etc/nixos/computers/my-computer/settings.nix
```
If it fails to build due to errors in the configuration, fix them, and try again. If the installation fails due to a package that fails to build, you may comment said package out until it is fixed in nixpkgs and try again.
6. Once NixOS is installed, set your user's password, replacing `your-user-here` with the username you previously chose.
```shell
nixos-enter --root /mnt --command 'passwd your-user-here'
```
7. You can now safely power off the system, remove the installation medium, and boot into the completed NixOS installation.

## Post-installation notes
- You will need to bring your own user's files (or start fresh), and might need to set some settings in some parts of the system (e.g. Noctalia's wallpaper settings, etc). I have my own on a backup, which allows me to easily transfer over everything and have the same system on every computer I own.
- When upgdating or upgrading NixOS, you will not have to manually type the full path to your device's configuration. Instead, if your default user shell stays FISH, you can simply use the provided shell abbreviations like `nix-update-now`, `nix-upgrade-boot` etc, and it will automatically point to the correct file on the computer, assuming your computer's name (hostname), directory its `settings.nix` module resides in, are all named the same and located in the correct place.
- You may be very confused about some things within the desktop, this is almost to be expected, since you would be using **my** configuration tailored specifically towards **my** needs and desires. Again, this whole guide is more for me to remember and for you to take inspiration from, rather than a copy-and-paste command guide.
- You can report any bugs and suggest features you may want, but I will most likely not offer support otherwise.
- If you have a metered network connection, this is not for you. If you have a weak computer, this is not for you. If you are not me, this is probably not for you either.
- Enjoy!

</details>