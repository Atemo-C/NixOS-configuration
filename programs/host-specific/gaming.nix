# This module can be imported in your host's `components.nix` module.
{ config, lib, pkgs, ... }: {
	environment.systemPackages = with pkgs; [
		# Nintendo DS emulator.
		desmume

		# Fast and multi-source CLI program for managing Minecraft mods and modpacks,
		# from sources like Modrinth, CurseForge, and GitHub Releases.
		ferium

		# Native GOG, Epic, and Amazon Games Launcher.
#		heroic

		# Vulkan and OpenGL overlay for monitor FPS and more.
		mangohud

		# Convenient alternative to GOverlay for setting up MangoHud.
		mangojuice

		# Modern GBA emulator with a focus on accuracy.
		mgba

		# Free, open source launcher for Minecraft.
		prismlauncher

		# Latest jdk version.
		jdk27

		# PlayStation 2 emulator.
		pcsx2

		# Rosalie's Mupen GUI (Nintendo64 emulator).
		rmg-wayland

		# Original Xbox emulator.
		xemu

		# In-development indie sandbox game about innovation and exploration.
		vintagestory

		# Make Steam's "Switch to desktop" option log out of the GameScope session,
		# allowing you to log in to Niri.
		(pkgs.writers.writeDashBin "steamos-session-select" ''
			exec ${pkgs.lib.getBin config.programs.steam.package}/bin/steam -shutdown
		'')
	];

	programs = {
		# Enable the RPCS3 PlayStation 3 emulator/debugger.
		rpcs3.enable = true;

		steam = {
			# Perpetuate the cycle of the modern PC gamer.
			enable = true;

			# Load the extest library into Steam,
			# to translate X11 input events to uinput events
			# (e.g. for using Steam Input on Wayland).
			extest.enable = true;

			# Add ProtonGE to Steam.
			extraCompatPackages = [ pkgs.proton-ge-bin ];

			gamescopeSession = {
				# Enable the GameScope session.
				enable = true;

				# Launch Steam in the GameScope session in its SteamOS mode.
				steamArgs = [ "-gamepadui" "-steamos3" "-steampal" "-steamdeck" ];
			};

			# Open ports in the firewall for Steam Local Network Game Transfers.
			localNetworkGameTransfers.openFirewall = true;

			# Modify the Steam package to add a few tools.
			package = pkgs.steam.override { extraEnv = {
				# Access to MangoHud.
#				MANGOHUD = true;

				# OBS Vulkan capture.
				OBS_VKCAPTURE = true;

				# Workaround for https://github.com/ValveSoftware/steam-for-linux/issues/9966
				DBUS_SYSTEM_BUS_ADDRESS = "";
			}; };

			# Open ports in the firewall for Steam Remote Play.
			remotePlay.openFirewall = true;
		};
	};

	networking.firewall = lib.mkIf (lib.elem pkgs.vintagestory config.environment.systemPackages) {
		# Open ports in the firewall for local and remote game discovery in Vintage Story.
		# • LAN only = 42420 TCP/UDP
		# • Lan + Global = 42420 TCP/UDP + 1900 UDP
		allowedTCPPorts = [ 42420 ];
		allowedUDPPorts = [ 42420 1900 ];
	};
}