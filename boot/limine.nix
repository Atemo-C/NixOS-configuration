# This module is imported in `/etc/nixos/global-modules.nix`.
{ lib, ... }: { boot.loader.limine = {
	# Enable the Limine bootloader.
	enable = true;

	# Enable BIOS boot support.
	biosSupport = true;

	# Enable EFI boot support.
	efiSupport = true;

	# Install the Limine EFI files as removable.
	efiInstallAsRemovable = true;

	# Set the correct partition index.
	partitionIndex = 1;

	# Maximug number of latest NixOS generations to keep in the boot menu.
	# Keeping this lower can prevent the `/boot` partition from running out of space.
	maxGenerations = 5;

	style = {
		# Background color.
		backdrop = "000000";

		# Use no wallpaper.
		wallpapers = lib.mkForce [];
	};
}; }