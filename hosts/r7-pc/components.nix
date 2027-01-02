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

	# Local Nix binary cache.
	./harmonia.nix

	# Other optional storage devices in the system.
	./storage/ps4-hdd.nix
	./storage/1tb-hdd.nix

	# Additional package groups to install.
	../../programs/host-specific/3d.nix
	../../programs/host-specific/gaming.nix

	# Display configuration.
	./display.nix

	# GPU configuration and utilities.
	./gpu.nix

	# Input devices and keyboard layout.
	./input.nix

	# Network configuration.
	./networking.nix

	# Nix settings for software compillation during rebuilds.
	./nix-builds.nix

	# Printing and scanning drivers and additional configurations.
	./printing.nix

	# Virtualisation software.
	../../virtualisation/virt-manager.nix

	# Bridged networking for Virt-Manager.
	../../virtualisation/libvirt-bridge.nix

	# ZRAM swap settings.
	./zram.nix
]; }