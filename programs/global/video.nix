# This module is imported in `/etc/nixos/global-modules.nix`.
{ config, lib, pkgs, ... }: let
	# Define the `obs-studio` package to install depending on GPU drivers.
	obsPkg = if config.hardware.activeGpu == "nvidia"
		then pkgs.obs-studio.override { cudaSupport = true; }
		else pkgs.obs-studio;
in {
	# Video4Linux2 Kernel module.
	boot = {
		extraModulePackages = [ config.boot.kernelPackages.v4l2loopback ];
		initrd.kernelModules = [ "v4l2loopback" ];
	};

	environment.systemPackages = with pkgs; [
		# Free and open source video editor, based on MLT and KDE Frameworks.
		kdePackages.kdenlive

		# Open h.265 video codec implementation.
		libde265

		# General-purpose media player, fork of MPlayer and mplayer2.
		(mpv.override {
			scripts = with pkgs.mpvScripts; [
				# MPRIS plugin for mpv.
				mpris

				# Script for mpv to skip sponsored segments of YouTube videos.
				sponsorblock
			];

			# Provide MPV with the full ffmpeg package.
			mpv-unwrapped = pkgs.mpv-unwrapped.override { ffmpeg = pkgs.ffmpeg-full; };
		})

		# Minimal CLI to control OBS Studio via obs-websocket.
		obs-cmd

		# V4L utils and libv4l, providing common image formats regardless of the v4l device.
		v4l-utils
	];

	programs.obs-studio = {
		# Enable OBS for video recording and livestreaming.
		enable = true;

		# OBS package to use.
		package = obsPkg;

		# OBS plugins to install.
		plugins = with pkgs.obs-studio-plugins; [
			# OBS Studio source, encoder, and video filter plugin to use GStreamer elements/pipelines.
			obs-gstreamer

			# Audio device and application capture using PipeWire.
			obs-pipewire-audio-capture

			# VAAPI support via GStreamer.
			obs-vaapi

			# Vulkan/OpenGL game capture.
			obs-vkcapture
		];
	};

	# Link MPV's configuration file to the user's home directory.
	systemd.user.tmpfiles.users.${config.user.name}.rules =
	lib.optional (lib.any (pkg: lib.hasPrefix "mpv" pkg.name) config.environment.systemPackages)
	"L+ %h/.config/mpv/mpv.conf - - - - /etc/nixos/programs/files/mpv.conf";
}