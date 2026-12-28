# This module is imported in `/etc/nixos/global-modules.nix`.
{ ... }: { security = {
	# Disable `sudo`.
	sudo.enable = false;

	run0 = {
		# Enable `run0`.
		enable = true;

		# Alias `sudo` to `run0`.
		enableSudoAlias = true;
	};
}; }