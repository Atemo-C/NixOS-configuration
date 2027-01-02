# This module imports all other modules used to create the general desktop experience.
# This module must be imported in your host's `components.nix` module,
# unless you intend on having a specific host have a different configuration.
{ ... }: { imports = [
	# Disko for fully declarative disk configuration.
	"${builtins.fetchTarball "https://github.com/nix-community/disko/archive/master.tar.gz"}/module.nix"

	# Limine bootloader.
	./boot/limine.nix

	# Plymouth boot splash screen.
	./boot/plymouth.nix

	# Kernel to use, boot timeout, kernel parameters…
	./boot/settings.nix

	# Niri Wayland compositor.
	./desktop/niri/niri.nix

	# Noctalia greeter (Display/Login manager).
	./desktop/noctalia/greeter.nix

	# Noctalia desktop shell.
	./desktop/noctalia/shell/shell.nix

	# Module that lets the user define their GPU.
	# For better and more tailored software support.
	./extra-modules/gpu-check.nix

	# Module that lets the user define their username and title.
	# Both of these options can be set in the `/etc/nixos/user/settings.nix` module.
	./extra-modules/name-module.nix

	# Module that lets the user define their primary network interface.
	# For network configuration in some software.
	./extra-modules/network-interface.nix

	# Apply keyboard layout configuration across the system.
	# The keyboard layout must be set in your host's `input.nix` module.
	./input/keyboard-layout.nix

	# Avahi configuration.
	./networking/avahi.nix

	# Blocky ad/tracker/etc network blocker.
	./networking/blocky.nix

	# NetworkManager configuration.
	./networking/networkmanager.nix

	# Programs shared across all systems.
	./programs/global/3d.nix
	./programs/global/accessories.nix
	./programs/global/android.nix
	./programs/global/audio.nix
	./programs/global/file-management.nix
	./programs/global/images.nix
	./programs/global/input.nix
	./programs/global/internet.nix
	./programs/global/multimedia.nix
	./programs/global/office.nix
	./programs/global/printing.nix
	./programs/global/shell-utilities.nix
	./programs/global/system-info.nix
	./programs/global/terminal-emulator.nix
	./programs/global/text.nix
	./programs/global/video.nix

	# Global Disko configuartion.
	./storage/disko-global.nix

	# Storage configuration and services.
	./storage/storage.nix

	# Audio configuration.
	./system/audio.nix

	# Language, date & time configuartion.
	./system/locale.nix

	# Nix settings and utilities.
	./system/nix-settings.nix

	# Proprietary NVIDIA GPU configuration for the Turing and later generations.
	# To use them, you must set `hardware.activeGpu = "nvidia";` in your host's `gpu.nix` module.
	./system/nvidia.nix

	# Optional settings to replace default suspend utilities with tools provided by `pmutils`.
	# By default, they are all disabled; Use them on computers where default suspend does not work.
	# (For example, revisions of the ThinkPad L510 laptop.)
	./system/pmutils.nix

	# Power management utilities and settings.
	./system/power.nix

	# Printing and scanning support.
	./system/printing.nix

	# Security settings and privilege escalation mechanisms configuration.
	./system/security.nix

	# OpenSSH settings.
	./system/ssh.nix

	# ZRAM swap configuration.
	./system/zram.nix

	# Theming modules.
	./theming/fonts.nix
	./theming/programs.nix
	./theming/terminal-colors.nix

	# Define the user name, groups, and other settings.
	./user/settings.nix

	# Define the user's shell and shell options.
	./user/shell.nix
]; }

# Below are other modules that can be imported in your host's `components.nix` module:
# • `/etc/nixos/input/midiplus-smartpad-macropad.nix.nix`
# • `/etc/nixos/input/opentabletdriver.nix.nix`
# • `/etc/nixos/input/zsa.nix`
# • `/etc/nixos/programs/host-specific/3d.nix`
# • `/etc/nixos/programs/host-specific/gaming.nix`
# • `/etc/nixos/system/amdgpu-overclocking.nix`
# • `/etc/nixos/virtualisation/libvirt-bridge.nix`
# • `/etc/nixos/virtualisation/virt-manager.nix`
# • `/etc/nixos/virtualisation/waydroid.nix`
# • `/etc/nixos/virtualisation/guest/libvirt.nix`
# Some other modules present in the configuration are imported into other relevant modules.