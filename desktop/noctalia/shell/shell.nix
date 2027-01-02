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

	# Link the Noctalia shell's configuration files to the user's home directory.
	systemd.user.tmpfiles.users.${config.user.name}.rules =
	lib.optionals config.programs.noctalia.enable [
		"L+ %h/.config/noctalia/general.toml - - - - /etc/nixos/desktop/noctalia/shell/configuration/general.toml"
		"L+ %h/.config/noctalia/theme.toml - - - - /etc/nixos/desktop/noctalia/shell/configuration/theme.toml"
		"L+ %h/.config/noctalia/host-settings.toml - - - - /etc/nixos/hosts/${config.networking.hostName}/noctalia.toml"
	];
}