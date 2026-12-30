# This module is imported in `/etc/nixos/global-modules.nix`.
{ config, lib, pkgs, ... }: {
	environment.systemPackages = with pkgs; [
		# Tool to read, write, and edit EXIF meta information.
		exiftool

		# Complete, cross-platform solution to record, convert and stream audio and video.
		ffmpeg-full

		# Command-line program to download image-galleries and collections from several image hosting sites.
		gallery-dl

		# Feature-rich command-line audio/video downloader.
		yt-dlp

		# Open source multimedia framework, and accompanying plugins.
		gst_all_1.gstreamer
		gst_all_1.gst-editing-services
		gst_all_1.gst-libav
		gst_all_1.gst-plugins-bad
		gst_all_1.gst-plugins-base
		gst_all_1.gst-plugins-good
		gst_all_1.gst-plugins-rs
		gst_all_1.gst-plugins-ugly
	];

	# Shell abbreviations. The following packages need to be installed for all to work:
	# • ffmpeg-full (in this module)
	# • gallery-dl (in this module)
	# • yt-dlp (in this module)
	# • tor (in the `/etc/nixos/programs/global/internet.nix` module)
	programs.fish.shellAbbrs = {
		# Downlad multimedia files from various online sources.
		imgdl = "gallery-dl -D ./";
		imgdl-tor = "gallery-dl --proxy socks5://localhost:9050 -D ./";

		# Download videos from various online sources.
		yt = "yt-dlp --sponsorblock-remove sponsor,selfpromo,interaction";
		yt-tor = "yt-dlp --sponsorblock-remove sponsor,selfpromo,interaction --proxy socks5://localhost:9050";

		# Download audio from various online sources.
		ytmp3 = "yt-dlp -x --audio-format mp3 --audio-quality 0 --sponsorblock-remove default";
		ytmp3-tor = "yt-dlp -x --audio-format mp3 --audio-quality 0 --sponsorblock-remove default --proxy socks5://localhost:9050";

		# Hide the default banner when using ffmpeg.
		ffmpeg = "ffmpeg -hide_banner";
		ffplay = "ffplay -hide_banner";
		ffprobe = "ffprobe -hide_banner";
	};

	# Link yt-dlp's configuration file to the user's home directory.
	systemd.user.tmpfiles.users.${config.user.name}.rules =
	lib.optional (lib.elem pkgs.yt-dlp config.environment.systemPackages)
	"L+ %h/.config/yt-dlp/config - - - - /etc/nixos/programs/files/yt-dlp.conf";
}