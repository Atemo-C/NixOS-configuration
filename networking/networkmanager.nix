# This module is imported in `/etc/nixos/global-modules.nix`.
{ config, lib, ... }: {
	# Manage the network with NetworkManager.
	networking.networkmanager.enable = true;

	# Add the user to the `networkmanager` group.
	users.users.${config.user.name}.extraGroups = lib.optional config.networking.networkmanager.enable "networkmanager";
	# Wait for the networking to be online during the boot process.
	# Only necessary if you have things like boot-time network drive mounting.
	systemd.services.NetworkManager-wait-online.enable = false;
}