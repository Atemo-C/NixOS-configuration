# This module can be imported in your host's `input.nix` module.
{ config, lib, pkgs, ... }: {
	environment.systemPackages = lib.optionals config.hardware.keyboard.zsa.enable (with pkgs; [
		# Graphical utility for ZSA keyboards.
		keymapp

		# CLI tool to flash firmware onto mechanical keyboard like ZSA's.
		wally-cli
	]);

	# Enable udev rules for ZSA keyboards.
	# This is necessary to make the above programs and more work properly.
	hardware.keyboard.zsa.enable = true;
}