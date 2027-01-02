# This module is imported in `/etc/nixos/hosts/r7-pc/components.nix`.
# It configures a Toshiba DT01ACA100 (3.5" 1TB 7200RPM HDD).

# https://blog.pankajraghav.com/2024/09/17/AUTOMOUNT.html
# https://github.com/NixOS/nixpkgs/issues/74281
# Thank you!
{ config, lib, pkgs, ... }: {
	# Mount for 1TB-HDD.
	fileSystems."/run/media/${config.user.name}/1TB-HDD" = {
		device = "/dev/disk/by-uuid/ef8bd29c-b597-4a15-8329-6ff04305880f";
		fsType = "btrfs";
		options = [
			"defaults"
			"rw"
			"nofail"
			"users"
			"exec"
			"compress=zstd:3"
			"x-systemd.automount"
			"x-systemd.device-timeout=8"
		];
	};

	# Passwordless decryption via USB key, with password fallback.
	environment.etc.crypttab.text = ''
		1TB-HDD UUID=8a4aaecf-e8e5-478b-b304-408558bf7576 /dev/disk/by-id/usb-Generic_Flash_Disk_94A5D05A-0:0 luks,nofail,keyfile-size=4096
	'';

	# Udev rules to unlock the encrypted drive when detected.
	services.udev.extraRules = ''
		SUBSYSTEM=="block" ENV{ID_WWN}=="0x5000039ffbc08b6c",\
		ENV{SYSTEMD_WANTS}="systemd-cryptsetup@1TB-HDD.service"
	'';

	# FISH shell abbreviations to backup to and from this disk.
	programs.fish.shellAbbrs = {
		backup = ''${pkgs.lib.getBin pkgs.rsync}/bin/rsync -av --progress -h --delete --delete-excluded --exclude-from="${config.users.users.${config.user.name}.home}/.exclude.txt" ${config.users.users.${config.user.name}.home}/ /run/media/${config.user.name}/1TB-HDD/Backup/'';

		reverse-backup = ''${pkgs.lib.getBin pkgs.rsync}/bin/rsync -av --progress -h /run/media/${config.user.name}/1TB-HDD/Backup/ ${config.users.users.${config.user.name}.home}/'';
	};
}