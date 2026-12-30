# This module is imported in `/etc/nixos/global-modules.nix`.
{ config, lib, ... }: { options.networking.primaryInterface = lib.mkOption {
	type = lib.types.nullOr lib.types.str;
	default = null;
	example = "enp12s0";
	description = "Name of the network interface to use throughout the system. null means to interface has been configured. You can see the currently active interface with the following command: ip a";
}; }