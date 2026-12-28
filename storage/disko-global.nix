# Global storage configuration using Disko.
# This module must be imported in your host's `components.nix` module.
{ disko.devices.disk.main = {
	type = "disk";

	content = {
		# Partition table.
		type = "gpt";

		# Partition layout.
		partitions = {
			# 2 MB partition for legacy BIOS-only systems.
			bios = {
				size = "2M";
				type = "EF02";
			};

			# 1 GB fat32 boot/ESP partition.
			esp = {
				size = "1G";
				type = "EF00";
				content = {
					type = "filesystem";
					format = "vfat";
					mountpoint = "/boot";
					mountOptions = [ "umask=077" ];
				};
			};

			# Encrypted swap volume.
			swap = {
				content = {
					type = "luks";
					name = "swap";

					content = {
						# Define the type as swap.
						type = "swap";

						# Enable hibernation support.
						resumeDevice = true;
					};
				};
			};

			# Encrypted root volume taking the remaining storage space.
			root = {
				size = "100%";

				content = {
					type = "luks";
					name = "storage";

					content = {
						# Btrfs filesystem.
						type = "btrfs";

						# Erase existing volumes if existing.
						extraArgs = [ "-f" ];

						# Btrfs subvolumes.
						subvolumes = {
							# Root subvolume with compression.
							"@" = {
								mountpoint = "/";
								mountOptions = [ "compress=zstd:3" ];
							};

							# Home subvolume with compression.
							"@home" = {
								mountpoint = "/home";
								mountOptions = [ "compress=zstd:3" ];
							};

							# Nix subvolume with compression and `noatime`.
							"@nix" = {
								mountpoint = "/nix";
								mountOptions = [ "compress=zstd:3" "noatime" ];
							};
						};
					};
				};
			};
		};
	};
}; }