# This module is imported in `/etc/nixos/global-modules.nix`.
{ config, lib, pkgs, ... }: let
	# Configuration shortcuts for theming.
	theme = {
		# Breeze Dark GTK theme.
		name = "Breeze-Dark";

		# Breeze Dark icon theme.
		icon = "breeze-dark";

		# Breeze Light cursor theme.
		cursor = "Breeze_Light";

		# Desired cursor size at 1× scale.
		size = 24;
	};
in {
	environment = {
		# Install the packages providing the desired theming elements.
		systemPackages = with pkgs.kdePackages; [
			# Breeze artwork.
			breeze

			# Breeze GTK themes.
			breeze-gtk

			# Breeze icon themes.
			breeze-icons
		];

		# Set the `XCURSOR_SIZE` and `XCURSOR_THEME` variables.
		# Some programs rely on this to correctly set the cursor size and theme.
		sessionVariables = {
			XCURSOR_SIZE = "${toString theme.size}";
			XCURSOR_THEME = "${theme.cursor}";
		};

		# Write theming configuration files to `/etc/theming/`.
		# These files are then linked to their proper location later on.
		etc = {
			# GTK 2 configuration file.
			"gtk-2.0/gtkrc".text = ''
				gtk-theme-name="${theme.name}"
				gtk-icon-theme-name="${theme.icon}"
				gtk-font-name="sans 11"
				gtk-cursor-theme-name="${theme.cursor}"
				gtk-cursor-theme-size=${toString theme.size}
				gtk-button-images=1
				gtk-menu-images=1
				gtk-sound-theme-name="freedesktop"
				gtk-sound-event-sounds=1
				gtk-enable-input-feedback-sounds=0
				gtk-error-bell=0
				gtk-xft-antialias=1
				gtk-xft-hinting=1
				gtk-xft-hintstyle="hintslight"
				gtk-xft-rgba="rgb"
			'';

			# GTK 3 configuration file.
			"gtk-3.0/settings.ini".text = ''
				[Settings]
				gtk-theme-name=${theme.name}
				gtk-icon-theme-name=${theme.icon}
				gtk-font-name=sans 11
				gtk-cursor-theme-name=${theme.cursor}
				gtk-cursor-theme-size=${toString theme.size}
				gtk-decoration-layout=:
				gtk-button-images=1
				gtk-menu-images=1
				gtk-sound-theme-name=freedesktop
				gtk-enable-event-sounds=1
				gtk-enable-input-feedback-sounds=0
				gtk-error-bell=0
				gtk-xft-antialias=1
				gtk-xft-hinting=1
				gtk-xft-hintstyle=hintslight
				gtk-xft-rgba=rgb
				gtk-application-prefer-dark-theme=1
			'';

			# GTK 4 configuration file.
			"gtk-4.0/settings.ini".text = ''
				[Settings]
				gtk-theme-name=${theme.name}
				gtk-icon-theme-name=${theme.icon}
				gtk-font-name="sans 11"
				gtk-cursor-theme-name=${theme.cursor}
				gtk-cursor-theme-size=${toString theme.size}
				gtk-decoration-layout=:
				gtk-sound-theme-name=freedesktop
				gtk-application-prefer-dark-theme=1
			'';

			# KDE & Qt configuration file.
			# This merges the Breeze Dark settings with the correct font settings.
			"theming/kdeglobals".text = ''
				${builtins.readFile "${pkgs.kdePackages.breeze}/share/color-schemes/BreezeDark.colors"}

				[General]
				font=sans,11,-1,5,50,0,0,0,0,0,Regular
				menuFont=sans,11,-1,5,50,0,0,0,0,0,Regular
				toolBarFont=sans,11,-1,5,50,0,0,0,0,0,Regular
				smallestReadableFont=sans,9,-1,5,50,0,0,0,0,0,Regular
				fixed=monospace,11,-1,5,50,0,0,0,0,0,Regular
			'';

			# KDE & Qt cursor configuration.
			"theming/kcminputrc".text = ''
				[Mouse]
				cursorTheme=${theme.cursor}
				cursorSize=${toString theme.size}
			'';

			# Theming configuration for the Noctalia shell.
			"theming/noctalia-shell.toml".text = ''
				# Theme for the Noctalia shell.
				# This file originates from `/etc/nixos/theming/programs.nix`.
				# It is linked to `/etc/nixos/desktop/noctalia/shell/configuration/theme.toml`, then to here.
				[theme]

				# Use the Breeze community template.
				community_palette = "Breeze"
				source = "community"

				# Use the pure black variant of the theme.
				pure_black_dark = true

					# Apply the theme to other programs.
					[theme.templates]
					builtin_ids = [ "luciole", "niri" ]
			'';

			# Cursor configuration for Niri.
			"theming/niri-cursor.kdl".text = ''
				// Cursor configuration.
				// This file originates from `/etc/nixos/theming/programs.nix`.
				// It is linked to `/etc/nixos/desktop/niri/configuration`, then to here.
				cursor {
					xcursor-theme "${theme.cursor}"
					xcursor-size ${toString theme.size}
				}
			'';
		};
	};

	programs.dconf = {
		# Enable dconf.
		enable = true;

		# Modify dconf settings to set some theming options.
		profiles.user.databases = [{ settings = {
			"org/gnome/desktop/interface" = {
				# Add icons to buttons.
				buttons-have-icons = true;

				# Prefer the dark theme variant.
				color-scheme = "prefer-dark";

				# Cursor theme to use.
				cursor-theme = "${theme.cursor}";

				# Cursor size to use.
				cursor-size = lib.gvariant.mkInt32 theme.size;

				# Use the main sans font configured in `/etc/nixos/theming/fonts.nix`.
				font-name = "sans";

				# Icon theme to use.
				icon-theme = "${theme.icon}";

				# Disable overlay scrollbars.
				overlay-scrolling = false;
			};

			# Show status shapes in buttons.
			"org/gnome/desktop/a11y/interface" = { show-status-shapes = true; };

			# Remove the close and other buttons.
			"org/gnome/desktop/wm/preferences" = { button-layout = ""; };

			"org/gnome/desktop/sound" = {
				# Enable event sounds.
				event-sounds = lib.gvariant.mkBoolean true;

				# Disable input feedback sounds.
				input-feedback-sounds = lib.gvariant.mkBoolean false;
			};
		}; }];
	};

	qt = {
		# Enable Qt configuration.
		enable = true;

		# Use the Breeze Qt style.
		style = "breeze";

		# Use the KDE platform theme.
		platformTheme = "kde";
	};

	# Apply the cursor settings to the Noctalia Greeter.
	services.displayManager.noctalia-greeter = {
		cursorTheme.name = "${theme.cursor}";
		settings.cursor.size = theme.size;
	};

	# Link theming files to the user's home directory.
	systemd.user.tmpfiles.users.${config.user.name}.rules = [
		# Link the KDE & Qt configuration files.
		"L+ %h/.config/kdeglobals - - - - /etc/theming/kdeglobals"
		"L+ %h/.config/kcminputrc - - - - /etc/theming/kcminputrc"

		# Link configuration files for GTK.
		"L+ %h/.gtkrc-2.0 - - - - /etc/gtk-2.0/gtkrc"
		"L+ %h/.config/gtk-3.0/settings.ini - - - - /etc/gtk-3.0/settings.ini"
		"L+ %h/.config/gtk-4.0/settings.ini - - - - /etc/gtk-4.0/settings.ini"
		"L+ %h/.config/gtk-4.0/gtk.css - - - - ${pkgs.kdePackages.breeze-gtk}/share/themes/${theme.name}/gtk-4.0/gtk.css"

		# Link Niri's cursor configuration file.
		"L+ /etc/nixos/desktop/niri/configuration/cursor.kdl - - - - /etc/theming/niri-cursor.kdl"

		# Link Noctalia's theming settings file.
		"L+ /etc/nixos/desktop/noctalia/shell/configuration/theme.toml - - - - /etc/theming/noctalia-shell.toml"
	];

	# Set the fallback cursor theme.
	# Conveniently, it is a nice if hacky way to set the cursor theme basically globally.
	xdg.icons.fallbackCursorThemes = [ "${theme.cursor}" ];
}