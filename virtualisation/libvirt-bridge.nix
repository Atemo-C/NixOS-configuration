# Bridged networking setup; Enabled if Virt-Manager is enabled.
# This is made for Ethernet setups.
# Your primary Ethernet network interface can be defined in your host's `networking.nix` module.
# This module can be imported in your host's `components.nix` module.
{ config, lib, ... }: { networking = rec {
	# Enable the `br0` network bridge over the desired network interface.
	bridges."br0".interfaces = lib.optional config.programs.virt-manager.enable "${config.networking.primaryInterface}";

	# Let DHCP configuration be used on the network bridge.
	interfaces = {
		${config.networking.primaryInterface}.useDHCP = lib.mkIf interfaces.br0.useDHCP false;
		br0.useDHCP = true;
	};

	# Unmanage the desired network interface when the network bridge is used.
	networkmanager.unmanaged = lib.optional interfaces.br0.useDHCP "${config.networking.primaryInterface}";
}; }