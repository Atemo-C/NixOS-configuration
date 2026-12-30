# This module is imported in `/etc/nixos/global-modules.nix`.
{ config, lib, pkgs, ... }: {
	environment = {
		systemPackages = with pkgs; [
			# Aspell spell checking.
			aspell

			# GNOME Character Map, based on the Unicode Character Database.
			gucharmap

			# Hunspell spell checking.
			hunspell

			# Modern and intuitive terminal-based text editor.
			micro
		];

		# Set the environment variable for the default text editor.
		variables.EDITOR = lib.mkIf (lib.elem pkgs.micro config.environment.systemPackages) "micro";
	};

	# Shell abbreviation to launch the text editor.
	programs.fish.shellAbbrs.m = lib.mkIf (lib.elem pkgs.micro config.environment.systemPackages) "micro";

	# Link Micro's configuration files to the user's home directory.
	systemd.user.tmpfiles.users.${config.user.name}.rules = lib.optionals
	(lib.elem pkgs.micro config.environment.systemPackages) [
		"L+ %h/.config/micro/colorschemes/ - - - - /etc/nixos/programs/files/micro/colorschemes/"
		"L+ %h/.config/micro/plug/ - - - - /etc/nixos/programs/files/micro/plug/"
		"L+ %h/.config/micro/syntax/ - - - - /etc/nixos/programs/files/micro/syntax/"
		"L+ %h/.config/micro/bindings.json - - - - /etc/nixos/programs/files/micro/bindings.json"
		"L+ %h/.config/micro/init.lua - - - - /etc/nixos/programs/files/micro/init.lua"
		"L+ %h/.config/micro/settings.json - - - - /etc/nixos/programs/files/micro/settings.json"
	];
}