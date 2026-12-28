# This module is imported in `/etc/nixos/global-modules.nix`.
{ config, lib, pkgs, ... }: {
	# Enable the Niri Wayland compositor.
	programs.niri.enable = true;

	# Install additional dependencies to have a more complete experience.
	environment.systemPackages = lib.optionals config.programs.niri.enable (with pkgs; [
		# Clipboard support.
		cliphist
		wl-clipboard

		# XWayland support.
		xwayland-satellite

		# Screenshot script.
		(callPackage ./packages/niri-screenshot.nix {})

		# Automatic window maximizing when alone on a workspace.
		(callPackage ./packages/oniri.nix {})
	]);

	# Link Niri's configuration directory to the user's home directory.
	systemd.user.tmpfiles.users.${config.user.name}.rules = lib.optional config.programs.niri.enable
	"L+ %h/.config/niri/ - - - - /etc/nixos/desktop/niri/configuration/";
}