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

It builds a common Niri + Noctalia desktop experience, which is shared across multiple hosts. Host-specific modules, such as hardware configurations and certain package groups to install, reside in each host's own directory, while the shared desktop experience is imported in the [`global-modules.nix`](./global-modules.nix) module.

It is a single-user system for general personal computing, targeting somewhat modern x86_64 CPUs (what do you mean, 2009 is not modern?). It is made for myself, and whilst it is not suited to most other people, everyone is free to take inspiration from this configuration. Using it as-is for yourself is not recommended.

## NixOS components
### NixOS channel
This configuration is made to be run with the `nixos-unstable-small` channel, though it can be used with the `nixos-unstable` channel if holding commits from this repository by about a week at a time.

The usage of the `nixos-unstable-small` channel makes this configuration unsuitable for weaker hardware, notably towards computers with a weak CPU and less than 8 GB of RAM, mostly due to added software compilation. This can be alleviated, in parts, by:
- Using the `nixos-unstable` channel instead, to avoid more software compilation
- Replacing most graphical programs with Flatpaks or AppImages
- Building the NixOS configuration from a more powerful remote builder
- Having a local Nix binary cache with a more powerful host that has already built everything
	(Both of the above options are lifesavers for weaker hardware)
- Having a large and fast swap space available
- Limiting the number of builds and CPU cores used by said builds with the `nix.settings.cores` and `nix.settings.max-jobs` settings
- Having `zram` swap configured to fit your hardware optimally.

I use this configuration on weaker hardware than what I have listed, so, it is definitely possible, though the experience might not be very pleasant during NixOS rebuilds. Trust me, I wish it would be lighter as well.

### Disko
Since NixOS does not yet have a built-in way to declaratively partition and format the storage device(s) where NixOS is installed onto, I use `disko`. This is, as of now, the only external tool I use in NixOS. \
https://github.com/nix-community/disko

### Nix Flakes, Home Manager, etc.
I do not use any of them. One can easily argue that they could make great parts of this configuration better, and if that is the case, that is great. But I find working in a 'standard' NixOS environment a lot more pleasant, if not a bit more tedious at times. But I enjoy it greatly, and at the end of the day, a computing experience I enjoy is quite important to me. This is also one of the reasons I like tightly integrated operating systems like Haiku.

### Other packaging formats
Flatpaks and AppImage support can easily be added with:
- `services.flatpak.enable = true;` and enabling a relevant XDG portal
- `programs.appimage.enable = true; programs.appimage.binfmt = true;`

I try to avoid them as much as I can. Nix promises many great things for packages, so, ideally, they have to work, and work great. If there happens to be a problem with a Nix package, my first instinct is to find the solution and fix it; Only if I cannot do so do I temporarily use something like an AppImage.

## Desktop components
### Boot loader
Limine is the bootloader. It is the nicest fully-featured bootloader I have come across yet, and I really enjoy it. \
This NixOS configuration supports booting on BIOS-only, Hybrid, and EFI-only systems by default. Secure boot has not been tested. If secure boot support interests you and you can reliably test it, feel free to open an issue with the steps needed to make it work. \
https://limine-bootloader.org

### Display/Login manager
Noctalia Greeter is the graphical greeter. It integrates with the Noctalia desktop shell and the Luciole file manager, and is thus a natural fit. \
After the first installation, you will need to go into the Noctalia shell's settings and synchronize its settings with the Noctalia Greeter. This is a one-time operation. \
https://github.com/noctalia-dev/noctalia-greeter

### Wayland compositor
Niri is the Wayland compositor. It is relatively lightweight, snappy, easy, full-featured, and the scrollable-tiling model is too enjoyable to live without. In addition, I also use the Oniri program, which automatically maximizes a window when it is the only one present on a workspace. I package Oniri myself as a standard Nix package in this configuration. \
However, note that Niri may not work on very old computers that do not support more "modern" GL features. For example, this is the case for my old ThinkPad L510, which can start Niri but no longer render it. \
https://github.com/niri-wm/niri \
https://github.com/Antiz96/oniri \
[`desktop/niri/packages/oniri.nix`](./desktop/niri/packages/oniri.nix)

### Desktop shell
Noctalia is the desktop shell. It integrates with the Noctalia Greeter and the Luciole file manager, and is thus a natural fit. Despite being very full-featured and pleasant to use, it usually runs with a footprint of under 180 MB of RAM, and lower still on more constrained hardware, being considerably lighter and snappier than many Quickshell-based alternatives I have tried. \
Note that many functionalities of the desktop now rely on Noctalia to be running. Though, many of its functionalities can be replaced with smaller individual components. \
https://noctalia.dev/shell

### Other notable component
All other important elements are present within the configuration, but here are a few I can think of that may have some importance:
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
- A touchscreen-capable display with Linux drivers already in the kernel, that can be plugged in via DisplayPort or HDMI
- A 1440p or 4K monitor for accurate scaling testing, that can be plugged in via DisplayPort or HDMI
- A good-condition CRT monitor (+ relevant adapters) for accurate retro and low-resolution testing
- An ultrawide monitor to configure more precise window and layer rules for a sane and ergonomic environment
- Hardware upgrades to make my life less miserable (most important on weaker machines):
	- 2×16 GB of DDR5 6000 MT/s desktop RAM (R7 PC upgrade, notably Kingston KF560C30-16, specific RAM requirements)
	- 2×4 GB of DDR4 laptop RAM (HP 250 G6 laptop upgrade)
	- 2×4 GB of DDR3 desktop RAM (Dell OptiPlex 380 upgrade)
	- 2×2 GB of PC3-8500 1066 MT/s RAM (ThinkPad L510 upgrade, specific RAM requirements)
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

---

# Using this configuration
> [!Warning]
> These installation steps are more of a reminder for me than a complete guide for you. I have a very specific way of setting up my NixOS hosts, which ensures close to perfect consistency, but may not be adapted to what you want.
>
> You can take inspiration and ideas from these instructions, but you should not blindly copy-paste anything from here, unless you are me (hello, me from whenever I install/re-install).
>
> This is also not for beginners or new Linux/NixOS users, and if you are to use this configuration, it is assumed that you have already analyzed it compteletly and understand exactly how it works.
>
> Instructions on how to create a bootable NixOS installation medium, configure the keyboard layout in the console, and the likes, are all already in the relevant NixOS manual and Wiki. As such, we will skip to a freshly booted live NixOS environment, where we will work within a terminal for all the following steps.
>
> Make sure to have backups, and to have both stable power delivery and networking.

<details>
<summary><b>[ You may click here to see the installation steps. ]</b></summary>

## Installing dependencies
1. Enter a shell as root with `sudo -i` (if you use `run0`, you may need to set a password for your user first with `passwd`).
2. If you do not want to use `nano`, install whichever text editor you want to use.
```shell
nix-env -iA nixos.<editor>
```
3. This configuration uses `disko` for declarative disk partitioning.
```shell
nix-env -iA nixos.disko
```

## Partitioning
### Desired layout
Here is the partitioning layout I use, on a single storage device:
- 2 MB partition for legacy BIOS support
- 1 GB boot/ESP partition (you can make this bigger if you keep many NixOS generations)
- X GB encrypted swap volume, where I decide on the amount depending on the hardware
- The remaining as an encrypted btrfs volume, with the following subvolumes:
	- `@` (`/`) with `zstd:3` compression
	- `@home` (`/home`) with `zstd:3` compression
	- `@nix` (`/nix`) with `zstd:3` compression and `noatime`.

### Configuring the storage device
1. Identify the storage device you want to install NixOS onto by running this:
```shell
lsblk -o NAME,SIZE,MODEL,ID
```
2. Copy/remember its ID. If no ID is available (e.g. in certain virtual machine environments), you can safely fall back to the standard block device names (e.g. `/dev/sda`) instead, even if it is not ideal.
3. With your text editor, create and open the **`disko.nix`** module. It is a temporary module for this installation.
```shell
<editor> disko.nix
```
4. In it, put your entire disko configuration. For this configuration, you can simply copy-paste [`./storage/disko-global.nix`](./storage/disko-global.nix), and add the following to it:
	- Add your device identified earlier:
	```nix
	# Temporary Disko file for initiall installation.
	{ disko.devices.disk.main = {
		type = "disk";

		# Device to format and partition.
		# When possible, prefer a stable identifier instead of something like `/dev/sda`.
		device = "/dev/disk/by-id/<your-disk-id-here>";

		…
	}; }
	```
	- Set the desired swap size:
	```nix
	…
	# Encrypted swap volume.
	swap = {
		size = "8G";
		…
	};
	…
	```
	- You may wish to add other options, such as key file unlocking for LUKS2-encrypted partitions, `allowDiscards` for SSDs under each's `settings`, or others.
5. Verify your changes carefully, then save and exit your editor.

### Applying the partitions (destructive from now on)
1. Clear any structure the storage device may already have, and create a clean GPT structure on it. This will erase all data on it.
```shell
sgdisk --zap-all --clear /dev/<your-disk-here>
```
2. Run this command to apply the previously created Disko configuration.
```shell
disko --mode destroy,format,mount disko.nix
```

## NixOS configuration
### Generating and backing up the hardware configuration
1. Generate the default NixOS configuration (without filesystems) and hardware configuration files:
```shell
nixos-generate-config --no-filesystems --root /mnt
```
2. Move the hardware configuration file away:
```shell
mv -v /mnt/etc/nixos/hardware-configuration.nix ~/
```
3. Remove all other files in the `/mnt/etc/nixos/` directory:
```shell
rm -v /mnt/etc/nixos/*
```

### Cloning the configuration and basic setup
1. Clone this repository to `/mnt/etc/nixos/`:
```shell
git clone https://github.com/Atemo-C/NixOS-configuration /mnt/etc/nixos
```
2. Choose a name for your host, all in lowercase and with no special characters (it has to fit `hostname` requirements, since it will also be used for your hostname). This will be the name used by your host on the network, the directory where its own modules will reside in, and will be used to automatically determine which host to build the configuration for when the system is installed.
3. Create the directory with your host's name `/mnt/etc/nixos/hosts/<your-host-here>`:
```shell
mkdir -v /mnt/etc/nixos/<your-host-here>
```
4. Move the hardware configuration file to your host's directory:
```shell
mv -v ~/hardware-configuration.nix /mnt/etc/nixos/hosts/<your-host-here>/
```
5. Edit the `disko.nix` module to only leave what is specific to your host (most importantly, the desired disk and the swap size). For example, it could look something like this:
```nix
# This module is imported in `/etc/nixos/hosts/<your-host-here>/components.nix`.
{ disko.devices.disk.main = {
	# Device to format and partition.
	# When possible, prefer a stable identifier instead of something like `/dev/sda`.
	device = "/dev/disk/by-id/<your-disk-id-here>";

	content.partitions = {
		swap = {
			# Swap size.
			size = "8G";

			# Enable discard; Enable on supported SSds only.
			content.settings.allowDiscards = true;
		};

		# Enable discard; Enable on supported SSDs only.
		root.content.settings.allowDiscards = true;
	};
}; }
```
6. Move the modified `disko.nix` module to your host's directory:
```
mv -v ~/disko.nix /mnt/etc/nixos/hosts/<your-host-here>/
```

### Configuring host-specific options
*All in `/etc/nixos/hosts/<your-host-here>/`*

#### `boot.nix`
To fully support legacy BIOS booting, the option `boot.loader.limine.biosDevice` must be defined:
```nix
# This module is imported in `/etc/nixos/hosts/<your-host-here>/components.nix`.

# Define the boot device for the Limine bootloader when booting in BIOS mode.
{ ... }: { boot.loader.limine.biosDevice = "/dev/disk/by-id/<your-disk-id-here>"; }
```

#### `gpu.nix`
- If you use an NVIDIA GPU from the Turing generation and later (1630 and above), you can set the option `hardware.activeGpu = "nvidia"`. This will enable the proprietary NVIDIA drivers. NVIDIA-specific variant of software will be installed.
- If you use a modern AMD GPU, set it to `amd`. AMD-specific variant of software will be installed.
- If you use older drivers or use Intel graphics, you can ignore creating this module entirely, or set it to `default`.
```nix
# This module is imported in `/etc/nixos/hosts/<your-host-here>/components.nix`.

# Which of the major GPU brands is used by the host.
# This is used to guide which variant of packages should be installed.
# Can be one of:
# • `default` (intel & co, older drivers, etc.)
# • `amd` (same as `default` but with packages optimized for modern AMD GPUs only)
# • `nvidia` (proprietary drivers, for the Turing generation and above only)
{ ... }: { hardware.activeGpu = "amd"; }
```

#### `input.nix`
Set your keyboard layout with the various `services.xserver.xkb = {};` options. Most settings set here should apply across all relevant environments (TTY, X11/XWayland, Wayland…).
```nix
# This module is imported in `/etc/nixos/hosts/<your-host-here>/components.nix`.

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

#### `networking.nix`
Set your hostname; It must be the same as the name given to your host's directory.
```nix
# This module is imported in `/etc/nixos/hosts/<your-host-here>/components.nix`.

# Name of the computer over the network.
# For this NixOS configuration, it must be the same as this host's directory name.
{ ... }: { networking.hostName = "<your-host-here>"; };
```

#### `zram.nix`
Set the desired compression algorithm and percentage of memory that can be stored in the ZRAM swap device.
```nix
# This module is imported in `/etc/nixos/hosts/<your-host-here>/components.nix`.
{ ... }: { zramSwap = {
	# Compression algorithm ZRAM should use.
	algorithm = "zstd";
#	algorithm = "lz4";

	# Maximum total amount of memory that can be stored in the ZRAM swap device.
	memoryPercent = 50;
}; }
```

#### `components.nix`
Once you have all the modules ready, we can create the `components.nix` module, which is an import list that imports the global modules and all host-specific modules we created. In our current example, it would look like this:
```nix
{ ... }: { imports = [
	# Modules shared across every desktop-focused host.
	../../global-modules.nix

	# The automatically-generated hardware configuration file.
	# Overrides to this module's options must be done separately from it.
	./hardware-configuration.nix

	# Disk partitioning with Disko.
	./disko.nix

	# BIOS boot device to use when booting in BIOS mode.
	./boot.nix

	# GPU configuration and utilities.
	./gpu.nix

	# Input devices and keyboard layout.
	./input.nix

	# Network configuration.
	./networking.nix

	# ZRAM swap settings.
	./zram.nix
]; }
```

#### Other modules and settings
These should be the essentials to get you going. However, you may look at the existing hosts in this configuration for examples of additional options, configurations, and modules you can have and set for your host.

### Configuring global options

#### User name and title
You can edit the `/mnt/etc/nixos/user/settings.nix` module to change the user's name and title, as, by default, they are mine.

#### Locale
You can edit the `/mnt/etc/nixos/system/global-modules.nix` to change your preferred language options, timezone, spell checking dictionaries to install, etc.

#### SSH
You can edit the `/mnt/etc/nixos/system/ssh.nix` to configure OpenSSH to your liking.

#### Others
You are encouraged to inspect every module in this NixOS configuration, and tweak them to your likings. Again, this configuration is made for me, so many things may need tweaking if you are to use or take inspiration from it.

## Installation
1. Verify all the changes you have made.
2. Check the basic syntax of all modules with the following command:
```shell
find /mnt/etc/nixos/ -type f -name '*.nix' -exec nix-instantiate --parse-only {} +
```
Fix any syntax errors if they exist.
3. If you want to, now is the time to change the NixOS channel to `nixos-unstable-small` (unless on a weaker system) and update it:
```shell
nix-channel --add https://channels.nixos.org/nixos-unstable-small nixos
nix-channel --update
```
4. Install the system with the following command; Replacing `<your-host-here>` with the hostname previously set. \
Additionally, you may include the `--no-root-passwd` option if you wish for your root user not to be accessible by default.
```shell
NIXOS_CONFIG=/mnt/etc/nixos/hosts/<your-host-here>/components.nix nixos-install
```
5. Once NixOS is installed, set your user's password, replacing `<your-user-here>` with the username previously set.
```shell
nixos-enter --root /mnt --command 'passwd <your-user-here>'
```
6. Once installed, you can safely power off the system, remove the installation medium, and boot into the completed NixOS installation.

## Post-installation notes
- You will need to create or bring your own user's files, and might need to set some things in some parts of the system after installation (e.g. Noctalia's wallpaper). I have my own backups, which allow me to easily transfer over everything and have the same system on every host I have.
- When updating or upgrading NixOS, you will not have to manually type the full path to your device's configuration. The correct path is automatically determined by the hostname, assuming everything is where it should be.
- There are many little things that make this desktop and console experience a bit unique or perhaps odd. Again, you are encouraged to look at all the NixOS modules and files to have a better understanding of the system; But you will probably have to tweak some things to get it to your liking.

Enjoy the system (especially me)!

</details>