# This module is imported in `/etc/nixos/hosts/r7-pc/components.nix`.
{ config, lib, ... }: {
	services = {
		harmonia.cache = {
			# Enable Harmonia. a Nix binary cache written in Rust.
			enable = true;

			# Paths to the signing keys to use for signing the cache.
			signKeyPaths = [ "/var/lib/harmonia/cache-priv-key.pem" ];
		};

		caddy = {
			# Enable the Caddy web server.
			enable = true;

			# Local reverse proxy.
			virtualHosts."http://192.168.1.118".extraConfig = "reverse_proxy 127.0.0.1:5000";
		};
	};

	# Open the relevant firewall port to allow the cache to be shared around.
	networking.firewall.allowedTCPPorts = lib.optional
	(config.services.caddy.enable && config.services.harmonia.cache.enable) 80;
}