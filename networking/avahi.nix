# This module is imported in `/etc/nixos/global-modules.nix`.
{ ... }: { services.avahi = {
	# Enable the Avahi daemon.
	enable = true;

	# Enable the mDNS NSS plug-in for IPv4.
	nssmdns4 = true;

	# Open the firewall for UDP port 5353.
	openFirewall = true;

	settings.publish = {
		# Whether to disable publishing in general.
		disable-publishing = false;

		# Whether to register mDNS address records for all local IP addresses.
		publish-addresses = true;

		# Whether to register a service of type "_workstation_tcp" on the local LAN.
		publish-workstation = true;
	};
}; }