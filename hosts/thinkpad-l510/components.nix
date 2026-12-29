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

	# Input devices and keyboard layout.
	./input.nix

	# Network configuration.
	./networking.nix

	# Nix settings for software compillation during rebuilds.
	./nix-builds.nix

	# Printing and scanning drivers and additional configurations.
	./printing.nix

	# Suspend and hibernation command replacements.
	./suspend.nix

	# ZRAM swap configuration.
	./zram.nix
]; }