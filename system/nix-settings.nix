# This module is imported in `/etc/nixos/global-modules.nix`.
{ config, lib, pkgs, ... }: {
	# Allow installation of unfree/proprietary software.
	nixpkgs.config.allowUnfree = true;
	environment.sessionVariables.NIXPKGS_ALLOW_UNFREE = lib.mkIf config.nixpkgs.config.allowUnfree "1";

	# Check hydra for the biuld status of a package.
	environment.systemPackages = with pkgs; [ hydra-check ];

	nix = {
		# Set the path of the NixOS configuration.
		nixPath = [
			"nixpkgs=/nix/var/nix/profiles/per-user/root/channels/nixos"
			"nixos-config=/etc/nixos/hosts/${config.networking.hostName}/components.nix"
			"/nix/var/nix/profiles/per-user/root/channels"
		];

		# Automatically replace files in store that have identical content with hard links to one copy.
		# This saves disk space.
		settings.auto-optimise-store = true;
	};

	# Nix-related shell abbreviations.
	programs.fish.shellAbbrs = rec {
		# List the NixOS generations.
		nix-list-gen = "run0 nixos-rebuild list-generations";
		nix-list-generations = nix-list-gen;

		# Download the latest graphical NixOS ISO.
		download-nix = "wget -v https://channels.nixos.org/nixos-unstable/latest-nixos-graphical-x86_64-linux.iso";

		# Download the latest minimal NixOS ISO.
		download-nix-mini = "wget -v https://channels.nixos.org/nixos-unstable/latest-nixos-minimal-x86_64-linux.iso";

		# Update the system immediately.
		nix-update-now = "run0 nixos-rebuild switch --quiet --log-format bar-with-logs";
		update-nix-now = nix-update-now;

		# Upgrade the system immediately.
		nix-upgrade-now = "run0 nixos-rebuild switch --upgrade --quiet --log-format bar-with-logs";
		upgrade-nix-now = nix-upgrade-now;

		# Update the system on next reboot.
		nix-update-boot = "run0 nixos-rebuild boot --quiet --log-format bar-with-logs";
		update-nix-boot = nix-update-boot;

		# Upgrade the system immediately.
		nix-upgrade-boot = "run0 nixos-rebuild boot --upgrade --quiet --log-format bar-with-logs";
		upgrade-nix-boot = nix-upgrade-boot;

		# Rollback to the previous generation immediately.
		nix-rollback-now = "run0 nixos-rebuild switch --rollback --quiet --log-format bar-with-logs";
		rollback-nix-now = nix-rollback-now;

		# Rollback to the previous generation on next reboot.
		nix-rollback-boot = "run0 nixos-rebuild boot --rollbcak --quiet --log-format bar-with-logs";
		rollback-nix-boot = nix-rollback-boot;

		# Erase all previous generations and other paths in the Nix store.
		nix-clean = "run0 nix-collect-garbage -d --quiet --log-format bar-with-logs && nix-collect-garbage -d --quiet --log-format bar-with-logs";
		clean-nix = nix-clean;

		# Build a temporary generation and switch to it immediately.
		nix-test = ''set -x CURRENTDIR $(pwd) && cd /tmp/ && run0 nixos-rebuild test --quiet --log-format bar-with-logs; cd "$CURRENTDIR'';
		test-nix = nix-test;

		# Build a NixOS ISO with a correct Nix module in the current directory.
		nix-build-iso = "nix-build '<nixpkgs/nixos>' -A config.system.build.isoImage -I nixos-config=configuration.nix --quiet --log-format bar-with-logs && cp -v -i result/iso/*.iso ./ && run0 nix-store --delete --ignore-liveness $(readlink -f result/) && rm -v result";
		build-nix-iso = nix-build-iso;
	};

	# Version of NixOS initially installed on the device and used as the configuration's base.
	# This should never be changed post-installation, even after upgrading NixOS.
	# It should only be changed on a clean install of a newer NixOS version,
	# and only after adapting the configuration to the newer version's potentially different defaults.
	system.stateVersion = "26.11";

	# Give the user ownership of the `/etc/nixos/` directory and all its files.
	systemd.tmpfiles.rules = [ "Z /etc/nixos 0755 ${config.user.name} users - -" ];
}