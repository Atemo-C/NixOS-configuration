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
		XDG_PUBLICSHARE_DIR="${config.users.users.${config.user.name}.home}/Other/Public"
		XDG_TEMPLATES_DIR="${config.users.users.${config.user.name}.home}/Other/Templates"
		XDG_VIDEOS_DIR="${config.users.users.${config.user.name}.home}/Videos"
'';

	# Shell abbreviations for simple file management operations.
	# This requires the `lsd` package to be installed (in `/etc/nixos/programs/global/file-management.nix`).
	programs.fish.shellAbbrs = lib.mkIf (lib.elem pkgs.lsd config.environment.systemPackages) rec {
		# List.
		l = "lsd --group-dirs first";
		list = l;

		# List all.
		la = "lsd --group-dirs first -A";
		list-all = la;

		# List long.
		ll = "lsd --group-dirs first -l";
		list-long = ll;

		# List tree.
		lt = "lsd --group-dirs first --tree";
		list-tree = lt;

		# List recursive.
		lr = "lsd --group-dirs first --recursive";
		list-recursive = lr;

		# List all+long.
		lal = "lsd --group-dirs first -Al";
		lla = lal;
		list-all-long = lal;
		list-long-all = lal;

		# List all+tree.
		lat = "lsd --group-dirs first -A --tree";
		lta = lat;
		list-all-tree = lat;
		list-tree-all = lat;

		# List all+recursive.
		lar = "lsd --group-dirs first -A --recursive";
		lra = lar;
		list-all-recursive = lar;
		list-recursive-all = lar;

		# List long+tree.
		llt = "lsd --group-dirs first -l --tree";
		ltl = llt;
		list-long-tree = llt;
		list-tree-long = llt;

		# List long+recursive.
		llr = "lsd --group-dirs first -l --recursive";
		lrl = llr;
		list-long-recursive = llr;
		list-recursive-long = llr;

		# List all+long+tree.
		lalt = "lsd --group-dirs first -Al --tree";
		latl = lalt;
		llta = lalt;
		llat = lalt;
		ltla = lalt;
		ltal = lalt;
		list-all-long-tree = lalt;
		list-all-tree-long = lalt;
		list-long-tree-all = lalt;
		list-long-all-tree = lalt;
		list-tree-long-all = lalt;
		list-tree-all-long = lalt;

		# List all+long+recursive.
		lalr = "lsd --group-dirs first -Al --recursive";
		larl = lalr;
		llra = lalr;
		llar = lalr;
		lrla = lalr;
		lral = lalr;
		list-all-long-recursive = lalr;
		list-all-recursive-long = lalr;
		list-long-recursive-all = lalr;
		list-long-all-recursive = lalr;
		list-recursive-long-all = lalr;
		list-recursive-all-long = lalr;
	};

	# Link file management configuration files to the user's home directory.
	systemd.user.tmpfiles.users.${config.user.name}.rules = [
		# Default programs to start when opening a file.
		"L+ %h/.config/mimeapps.list - - - - /etc/nixos/storage/files/mimeapps.list"

		# Default user directories.
		"L+ %h/.config/user-dirs.dirs - - - - /etc/nixos/storage/files/user-dirs.dirs"
	];
}