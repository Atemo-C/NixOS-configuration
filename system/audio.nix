# This module is imported in `/etc/nixos/global-modules.nix`.
{ config, lib, pkgs, ... }: lib.mkIf config.services.pipewire.enable {
	# Enable the playerctld daemon for media control.
	services.playerctld.enable = true;

	# Make installed MIDI soundfonts accessible in `/run/current-system/sw/share/`.
	environment.pathsToLink = [ "/share/soundfonts" ];

	# Enable the RealtimeKit system service.
	# It hands out realtime scheduling priority to user processes on demand.
	# For example, PipeWire uses this to acquire realtime priority.
	security.rtkit.enable = true;
}