# This module is imported in `/etc/nixos/global-modules.nix`.
{ config, lib, pkgs, ... }: {
	services = {
		# Enable periodic scrubbing on Btrfs.
		btrfs.autoScrub.enable = true;

		# Enable periodic SSD TRIM.
		# This may not be necessary on filesystems with a similar function enabled.
		fstrim.enable = true;

		# Enable the GVfs userspace virtual filesystem.
		gvfs.enable = true;

		samba = {
			# Enable Samba, the SMB/CIFS protocol.
			enable = false;

			# Which Samba package to use.
			package = pkgs.samba4Full;

			# Enable user-configurable Samba shares.
			usershares.enable = false;

			# Enable opening the default ports in the firewall for Samba.
			openFirewall = false;
		};

		samba-wsdd = {
			# Enable Web Services Dynamic Discovery host daemon.
			# This enable (Samba) hosts, like your local NAS device,
			# to be found by Web Service Discovery Clients like Windows.
			enable = false;

			# Open the required firewall ports for samba-wsdd.
			openFirewall = false;
		};

		smartd = {
			# Enable the smartd daemon from the smartmontools package.
			enable = true;

			# Skip periodic SMART checks with a drive is sleeping or in standby.
			defaults.autodetected = "-a -n standby,q";
		};

		# Enable the udisks 2 DBus service,
		# allowing programs to query and manipulate storage dveices.
		udisks2.enable = true;
	};

	# Add the user to the `samba` group.
	users.users.${config.user.name}.extraGroups = lib.optional config.services.samba.enable "samba";

	# Configure the user's default directories.
	environment.etc."nixos/storage/files/user-dirs.dirs".text = ''
		XDG_DESKTOP_DIR="${config.users.users.${config.user.name}.home}/Other/Desktop"
		XDG_DOCUMENTS_DIR="${config.users.users.${config.user.name}.home}/Documents"
		XDG_DOWNLOAD_DIR="${config.users.users.${config.user.name}.home}/Downloads"
		XDG_MUSIC_DIR="${config.users.users.${config.user.name}.home}/Music"
		XDG_PICTURES_DIR="${config.users.users.${config.user.name}.home}/Images"
		XDG_PROJECTS_DIR="${config.users.users.${config.user.name}.home}/Projects"
		XDG_PUBLICSARE_DIR="${config.users.users.${config.user.name}.home}/Other/Public"
		XDG_TEMPLATES_DIR="${config.users.users.${config.user.name}.home}/Other/Templates"
		XDG_VIDEOS_DIR="${config.users.users.${config.user.name}.home}/Videos"
'';

	# Link file management configuration files to the user's home directory.
	systemd.user.tmpfiles.users.${config.user.name}.rules = [
		# Default programs to start when opening a file.
		"L+ %h/.config/mimeapps.list - - - - /etc/nixos/storage/files/mimeapps.list"

		# Default user directories.
		"L+ %h/.config/user-dirs.dirs - - - - /etc/nixos/storage/files/user-dirs.dirs"
	];
}