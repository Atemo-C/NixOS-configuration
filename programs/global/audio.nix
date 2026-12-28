# This module is imported in `/etc/nixos/global-modules.nix`.
{ config, lib, pkgs, ... }: {
	environment.systemPackages = with pkgs; [
		# Utilities for ALSA.
		alsa-utils

		# Audio player.
		audacious

		# Sound editor.
		audacity

		# Music tag editor.
#		eartag

		# Volume and sound control.
		pwvucontrol

		# Low-level control GUI for PipeWire.
		coppwr

		# Frank Wen's pro-quality GM/GS soundfont.
		soundfont-fluid
	];

	# Shell abbreviations to play online audio feeds.
	# This requires `mpv`, which is to be installed in the `/etc/nixos/programs/multimedia.nix` module.
	programs.fish.shellAbbrs = (
		let mpv-ytb = ''mpv --no-video "https://www.youtube.com/watch?v="'';
		streams = [
			{ name = "lofi-synthwave";  id = "4xDzrJKXOOY"; }
			{ name = "lofi-escape";     id = "S_MOd40zlYU"; }
			{ name = "lofi-rain";       id = "-OekvEFm1lo"; }
			{ name = "lofi-medieval";   id = "IxPANmjPaek"; }
			{ name = "lofi-deepsleep";  id = "xORCbIptqcc"; }
			{ name = "lofi-guitar";     id = "E_XmwjgRLz8"; }
			{ name = "lofi-fireplace";  id = "q_4KI-ChIIs"; }
			{ name = "lofi-halloween";  id = "0sfDth4lMLc"; }
			{ name = "lofi-calmjazz";   id = "A8jDx9TLMQc"; }
			{ name = "lofi-classical";  id = "jXAEIWcGXwE"; }
			{ name = "lofi-christmas";  id = "4t4AQ15yj1M"; }
			{ name = "lofi-piano";      id = "N0snMcR6aaA"; }
			{ name = "lofi-sleep";      id = "JD-kMIpDfnY"; }
			{ name = "lofi-jazz";       id = "E2vONfzoyRI"; }
			{ name = "lofi-asian";      id = "1Tl2FtV06qo"; }
			{ name = "lofi-sad";        id = "CwPCy1GLS38"; }
			{ name = "lofi-pomodoro";   id = "qGohtGC5Rtk"; }
			{ name = "lofi-synthsleep"; id = "GSfT7H87zq4"; }
			{ name = "lofi-study";      id = "rFZHOHl-L8A"; }
		];
		abbrs = builtins.listToAttrs (
			map (stream: {
				name = stream.name;
				value = ''${mpv-ytb}${stream.id}"'';
			}) streams
		);
		in abbrs
	);
}