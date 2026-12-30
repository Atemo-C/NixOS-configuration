# This module is imported in `/etc/nixos/global-modules.nix`.
{ pkgs, ... }: { boot = {
	# Linux Kernel package to use.
	kernelPackages = pkgs.linuxPackages_zen;
#	kernelPackages = pkgs.linuxPackages_latest;

	loader = {
		# Let the installation process modify EFI boot variables.
		efi.canTouchEfiVariables = true;

		# Timeout in seconds until the bootloader starts the default menu item.
		timeout = 1;
	};

	# Use full preemption to help performances for certain use cases.
	kernelParams = [ "preempt=full" ];
}; }