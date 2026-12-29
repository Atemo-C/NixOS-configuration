# This module is imported in `/etc/nixos/hosts/thinkpad-l510/components.nix`.
{ config, ... }: { networking = {
	# Name of the computer over the network.
	# For this NixOS configuration, it must be the same as this host's directory name.
	hostName = "thinkpad-l510";

	# Define the primary Ethernet network interface.
	# It can be seen by running `ip a`.
	# Be sure to update it if needed.
	primaryInterface = "enp8s0";

	# Enable Wake-On-LAN on the relevant network interface.
	interfaces."${config.networking.primaryInterface}".wakeOnLan.enable = true;
	firewall.allowedUDPPorts = [ 9 ];

	# Disable ModemManager on devices with no cellular data capability or usage.
	modemmanager.enable = false;
}; }