# This module is imported in `/etc/nixos/hosts/r7-pc/components.nix`.
{ config, lib, ... }: let
	# Settings for the Acer XV242Y.
	acer-xv242y = {
		# Full EDID-provided name of the monitor.
		name = "Acer Technologies XV242Y TL1EE0018521";

		# Physical connector of the monitor on the graphics device.
		# This may not be as stable as the full EDID-provided name.
		# However, this is the only option for the TTY and GameScope.
		connector = "DP-1";

		# Width (in pixels) of the monitor.
		width = 1920;

		# Height (in pixels) of the monitor.
		height = 1080;

		rate = {
			# Refresh rate of the monitor, used by everything but Niri.
			normal = 120;

			# Exact refresh rate of the monitor, required by Niri.
			exact = 119.982;
		};
	};

	# Settings for the Dell E207WFP.
	dell-e207wfp = {
		# Full EDID-provided name of the monitor.
		name = "Dell Inc. DELL E207WFP CK62776BCE1L";

		# Physical connector of the monitor on the graphics device.
		# This may not be as stable as the full EDID-provided name.
		# However, this is the only option for the TTY and GameScope.
		connector = "DP-2";

		# Width (in pixels) of the monitor.
		width = 1680;

		# Height (in pixels) of the monitor.
		height = 1050;

		rate = {
			# Refresh rate of the monitor, used by everything but Niri.
			normal = 60;

			# Exact refresh rate of the monitor, required by Niri.
			exact = 59.883;
		};
	};
in {
	# Display configuration for the TTY.
	boot.kernelParams = [
		"video=${acer-xv242y.connector}:${toString acer-xv242y.width}x${toString acer-xv242y.height}@${toString acer-xv242y.rate.normal}"
		"video=${dell-e207wfp.connector}:${toString dell-e207wfp.width}x${toString dell-e207wfp.height}@${toString dell-e207wfp.rate.normal}"
	];

	# Display configuration for the Noctalia Greeter.
	services.displayManager.noctalia-greeter.settings.output = {
		layout = "${acer-xv242y.name}:0,0; ${dell-e207wfp.name}:${toString acer-xv242y.width},0";
		refresh_rate = "${acer-xv242y.name}:${toString acer-xv242y.rate.normal}; ${dell-e207wfp.name}:${toString dell-e207wfp.rate.normal}";
	};

	# Display configuration for the Niri Wayland compositor.
	environment.etc."nixos/desktop/niri/configuration/output.kdl".text = ''
		// This file is for the r7-pc host in this configuration.
		// /etc/nixos/hosts/r7-pc/display.nix
		output "${acer-xv242y.name}" {
			// Resolution and refresh rate.
			mode "${toString acer-xv242y.width}x${toString acer-xv242y.height}@${toString acer-xv242y.rate.exact}"

			// Variable refresh rate on demand.
			variable-refresh-rate on-demand=true

			// Focus this monitor on startup.
			focus-at-startup

			// Position of the monitor.
			position x=0 y=0
		}

		output "${dell-e207wfp.name}" {
			// Resolution and refresh rate.
			mode "${toString dell-e207wfp.width}x${toString dell-e207wfp.height}@${toString dell-e207wfp.rate.exact}"

			// Position of the monitor.
			position x=${toString acer-xv242y.width} y=0
		}
	'';

	# Display configuration for the dedicated GameScope session.
	# The single main monitor is preferred and configured.
	programs.steam.gamescopeSession.args = [
		"-r" "${toString acer-xv242y.rate.normal}"
		"-O" "${acer-xv242y.connector}"
	];
}