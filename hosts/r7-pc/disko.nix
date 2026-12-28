# This module is imported in `/etc/nixos/hosts/r7-pc/components.nix`.
{ disko.devices.disk.main = {
	# Device to format and partition.
	# When possible, prefer a stable identifier instead of something like `/dev/sda`.
	device = "/dev/disk/by-id/nvme-CT2000P510SSD5_2522E9C132DC";

	content.partitions = {
		swap = {
			# Swap size.
			size = "24G";

			content.settings = {
				# Enable discard; Enable on supported SSDs only.
				allowDiscards = true;

				# USB flash drive as decryption key, with manual password fallback.
				# If you use one, keep it very well-hidden, and only use it when safe to.
				keyFileSize = 4096;
				keyFile = "/dev/disk/by-id/usb-Generic_Flash_Disk_94A5D05A-0:0";
				keyFileTimeout = 10;
			};
		};

		root.content.settings = {
			# Enable discard; Enable on supported SSDs only.
			allowDiscards = true;

			# USB flash drive as decryption key, with manual password fallback.
			# If you use one, keep it very well-hidden, and only use it when safe to.
			keyFileSize = 4096;
			keyFile = "/dev/disk/by-id/usb-Generic_Flash_Disk_94A5D05A-0:0";
			keyFileTimeout = 10;
		};
	};
}; }

# Additional device encryption settings.
# All commands here must be run as root.
#
# Here is how to create a dedicated USB flash drive for
# unlocking your LUKS-encrypted system (secure it away!):
# 1. Generate a random key with `dd`, like so:
#    • dd if=/dev/random of=disk-key.key bs=4096 count=1
#
# 2. Add the key to your encrypted storage partition(s) that use the same password:
#    • cryptsetup luksAddKey /dev/your-encrypted-partition-here ./disk-key.key
#    (repeat if you have multiple encrypted partitions)
#
# 3. Write the key file to the USB flash drive (ALL data on it will be erased):
#    • dd if=disk-key.key of=/dev/your-usb-flash-drive-here
#
# 4. Add the relevant options to all of your relevant LUKS-encrypted partitions,
#    as seen either above or in other disko modules within this configuration.