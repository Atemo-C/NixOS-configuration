{ config, lib, pkgs, ... }: let
	# Configuration shortcuts for theming.
	theme = {
		# GTK theme name provided by the relevant package.
		name = "Breeze-Dark";

		# Icon theme provided by the relevant package.
		icon = "breeze-dark";

		# Cursor theme provided by the relevant package.
		cursor = "Breeze_Light";

		# Desired cursor size at 1× scale.
		size = 24;
	};
in {
	environment = {
		systemPackages = with pkgs; [
			# Breeze GTK theme.
			kdePackages.breeze-gtk

			# Breeze icon theme.
			kdePackages.breeze-icons
		];

		# Link `/run/current-system/sw/share/color-schemes`.
		pathsToLink = [ "/share/color-schemes" ];
	};

	programs.dconf = {
		# Enable dconf.
		enable = true;

		profiles.user.databases = [{ settings = {
			"org/gnome/desktop/interface" = {
				# Add icons to buttons.
				buttons-have-icons = true;

				# Which color mode to prefer.
				color-scheme = "prefer-dark";

				# Cursor theme to use.
				cursor-theme = "${theme.cursor}";

				# Cursor size to use.
				cursor-size = lib.gvariant.mkInt32 theme.size;

				# Font to use.
				font-name = "sans";

				# Icon theme to use.
				icon-theme = "${theme.icon}";

				# Disable overlay scrollbars.
				overlay-scrolling = false;

				# Toolbar icon size.
				toolbar-icon-size = "GTK_ICON_SIZE_LARGE_TOOLBAR";

				# Toolbar style.
				toolbar-style = "GTK_TOOLBAR_ICONS";
			};

			# Show status shapes in buttons.
			"org/gnome/desktop/a11y/interface" = { show-status-shapes = true; };

			# Remove the close button.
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
		# Enable Qt configuration, including theming.
		enable = true;

		# Use the Breeze Qt style.
		style = "breeze";

		# Use the KDE platform theme.
		platformTheme = "kde";
	};

	environment.etc = {
		# GTK 2 configuration file.
		"theming/gtk2.rc".text = ''
gtk-theme-name="${theme.name}"
gtk-icon-theme-name="${theme.icon}"
gtk-font-name="sans 11"
gtk-cursor-theme-name="${theme.cursor}"
gtk-cursor-theme-size=${toString theme.size}
gtk-toolbar-style=GTK_TOOLBAR_ICONS
gtk-toolbar-icon-size=GTK_ICON_SIZE_LARGE_TOOLBAR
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
		"theming/gtk3.ini".text = ''
[Settings]
gtk-theme-name=${theme.name}
gtk-icon-theme-name=${theme.icon}
gtk-font-name=sans 11
gtk-cursor-theme-name=${theme.cursor}
gtk-cursor-theme-size=${toString theme.size}
gtk-toolbar-style=GTK_TOOLBAR_ICONS
gtk-toolbar-icon-size=GTK_ICON_SIZE_LARGE_TOOLBAR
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
		"theming/gtk4.ini".text = ''
[Settings]
gtk-theme-name=${theme.name}
gtk-icon-theme-name=${theme.icon}
gtk-font-name="sans 11"
gtk-cursor-theme-name=${theme.cursor}
gtk-cursor-theme-size=${toString theme.size}
gtk-sound-theme-name=freedesktop
gtk-application-prefer-dark-theme=1
'';

		# Xsettingsd configuration file.
		# Xsettingsd is not run anywhere.
		# However, I did come across legacy programs that, for some reason,
		# still look for this file to apply their configuration correctly.
		# Old software is fun, not.
		"theming/xsettingsd.conf".text = ''
Net/ThemeName "${theme.name}"
Net/IconThemeName "${theme.icon}"
Gtk/CursorThemeName "${theme.cursor}"
Net/SoundThemeName "freedesktop"
Net/EnableEventSounds 1
Net/EnableInputFeedbackSounds 0
Xft/Antialias 1
Xft/Hinting 1
Xft/HintStyle "hintslight"
Xft/RGBA "rgb"
'';

		# KDE & Qt configuration file.
		"theming/kdeglobals".text = ''
${builtins.readFile "${pkgs.kdePackages.breeze}/share/color-schemes/BreezeDark.colors"}

[General]
font=Ubuntu Nerd Font,11,-1,5,50,0,0,0,0,0,Regular
menuFont=Ubuntu Nerd Font,11,-1,5,50,0,0,0,0,0,Regular
toolBarFont=Ubuntu Nerd Font,11,-1,5,50,0,0,0,0,0,Regular
smallestReadableFont=Ubuntu Nerd Font,9,-1,5,50,0,0,0,0,0,Regular
fixed=UbuntuMono Nerd Font,11,-1,5,50,0,0,0,0,0,Regular
'';
	};

	# Link theming files to the user's home directory.
	systemd.user.tmpfiles.users.${config.user.name}.rules = [
		# Link the Breeze Dark color scheme for Qt programs.
		"L+ %h/.config/kdeglobals - - - - /etc/theming/kdeglobals"

		# Link configuration files for GTK programs.
		"L+ %h/.gtkrc-2.0 - - - - /etc/theming/gtk2.rc"
		"L+ %h/.config/gtk-3.0/settings.ini - - - - /etc/theming/gtk3.ini"
		"L+ %h/.config/gtk-4.0/settings.ini - - - - /etc/theming/gtk4.ini"
		"L+ %h/.config/gtk-4.0/gtk.css - - - - /run/current-system/sw/share/themes/Breeze-Dark/gtk-4.0/gtk.css"
		"L+ %h/.config/xsettingsd/xsettingsd.conf - - - - /etc/theming/xsettingsd.conf"
	];

	# Set the fallback cursor theme.
	# It is also a nice if hacky way to set the cursor theme almost globally.
	xdg.icons.fallbackCursorThemes = [ "${theme.cursor}" ];
}