# This module is imported in `/etc/nixos/global-modules.nix`.
{ pkgs, ... }: {
	environment.systemPackages = with pkgs; [
		# Run certain Windows programs in isolated WINE prefixes (bottles).
		(bottles.override { removeWarningPopup = true; })

		# Offline password manager.
		keepassxc

		# Tool to write image files to portable media.
		# (e.g. ISO -> Bootable USB flash drive)
		mediawriter

		# Remote desktop client written in GTK.
		remmina

		# Tool to write Windows ISO files to USB flash drives.
		woeusb
	];

	# Workaround to make Fedora's Media Writer work when QT theming is enabled.
	nixpkgs.overlays = [
		(final: prev: {
			mediawriter = prev.mediawriter.overrideAttrs (old: {
				qtWrapperArgs = (old.qtWrapperArgs or []) ++ [
					"--prefix"
					"QML_IMPORT_PATH"
					":"
					(final.lib.makeSearchPath "lib/qt-6/qml" [
						final.kdePackages.kirigami.passthru.unwrapped
						final.kdePackages.qqc2-desktop-style
						final.kdePackages.sonnet
					])
				];
			});
		})
	];
}