# This module is imported in `/etc/nixos/global-modules.nix`.
{ config, lib, ... }: { services.displayManager.noctalia-greeter = {
	# Enable the Noctalia Greeter.
	enable = true;

	# Passwordless synchronization between the Noctalia shell and Greeter.
	passwordlessSyncUsers = lib.optional config.programs.noctalia.enable "${config.user.name}";
}; }