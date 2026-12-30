# Enabling printing/scanning support.
# This module is imported in `/etc/nixos/global-modules.nix`.
# Enable additional drivers with `services.printing.drivers` in your host's `printing.nix` module.
# See https://wiki.nixos.org/wiki/Printing#Adding_printers for a list of available drivers.
{ config, lib, ... }: {
	# Enable printing support through the CUPS daemon.
	services.printing.enable = true;

	# Add the user to the `lp` and `scanner` groups.
	users.users.${config.user.name}.extraGroups = lib.optionals config.services.printing.enable [ "lp" "scanner" ];
}