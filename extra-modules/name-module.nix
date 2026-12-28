# Create the options `user.name` and `user.title`.
# This allows to define the user's name and title once and reuse it everywhere.
# This module is imported in `/etc/nixos/global-modules.nix`.
{ lib, ... }: { options.user = {
	name = lib.mkOption {
		type = lib.types.strMatching "^[a-zA-Z0-9-]{1,31}$";
		default = "user-name";
		description = "The name of the user account. [a-Z] [0-9] [-]";
	};

	title = lib.mkOption {
		type = lib.types.str;
		default = "Fancy user name";
		description = "The description (title, fancier name) of the user.";
	};
}; }