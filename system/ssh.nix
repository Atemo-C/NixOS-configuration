# This module is imported in `/etc/nixos/global-modules.nix`.
{ config, ... }: { services.openssh = {
	# Enable the OpenSSH secure shell daemon.
	enable = true;

	# Port(s) the SSH daemon should listen to.
	ports = [ 4096 ];

	# Only allow login for the normal user.
	settings = {
		AllowUsers = [ "${config.user.name}" ];
		PermitRootLogin = "no";
	};

	# Start an instance for each incoming connection.
	startWhenNeeded = true;
}; }