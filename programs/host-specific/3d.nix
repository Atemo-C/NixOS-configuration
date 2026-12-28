# This module can be imported in your host's `components.nix` module.
{ config, pkgs, ... }: let
	# Define which Blender package to install, depending on GPU drivers.
	blenderPkg = if config.hardware.activeGpu == "nvidia"
		then pkgs.blender.override { cudaSupport = true; }
		else if config.hardware.activeGpu == "amd" then pkgs.blender.override { config = {
			cudaSupport = false;
			rocmSupport = true;
		}; }
		else pkgs.blender;
in { environment.systemPackages = with pkgs; [
	# 3D creation, animation, and publishing system.
	blenderPkg

	# Design and visualize your future home.
	# Installing this may cause Flatpaks to not work.
	# https://github.com/NixOS/nixpkgs/issues/365726
	sweethome3d
]; }