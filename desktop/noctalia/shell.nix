# This module is imported in `/etc/nixos/global-modules.nix`.
{ config, lib, ... }: {
	programs.noctalia = {
		# Enable the Noctalia desktop shell.
		enable = true;

		# Enable the services used by Noctalia's integrations.
		# By default, these include:
		# • The NetworkManager service
		# • Bluetooth support
		# • Power management with `upower`
		# • The power profiles daemon.
		# Any of them can be `lib.mkForce`'d to `false`.
		recommendedServices.enable = true;

		# Enable a systemd user service for Noctalia,
		# allowing it to automatically start and stop with the desktop.
		systemd.enable = true;
	};

	# Link Noctalia's main configuration file to the user's home directory.
	systemd.user.tmpfiles.users.${config.user.name}.rules = lib.optional config.programs.noctalia.enable
	"L+ %h/.local/state/noctalia/settings.toml - - - - /etc/nixos/desktop/noctalia/shell-config.toml";
}