# This module is imported in `/etc/nixos/global-modules.nix`.
{ pkgs, ... }: {
	i18n = rec {
		# Default locale of the system.
		defaultLocale = "en_GB.UTF-8";

		# Extra locale settings for specific elements.
		extraLocaleSettings = {
			LC_ADDRESS = "fr_FR.UTF-8";
			LC_IDENTIFICATION = defaultLocale;
			LC_MEASUREMENT = defaultLocale;
			LC_MONETARY = defaultLocale;
			LC_NAME = defaultLocale;
			LC_NUMERIC = defaultLocale;
			LC_PAPER = defaultLocale;
			LC_TELEPHONE = defaultLocale;
			LC_TIME = defaultLocale;
		};
	};

	time = {
		# The timezone used when displaying times and dates.
		# See https://wikipedia.org/wiki/List_of_tz_database_time_zones for this setting.
		timeZone = "Europe/Paris";

		# Whether to keep the hardware clock in local time instead of UTC.
		hardwareClockInLocalTime = true;
	};

	# Spell checking dictionaries.
	environment.systemPackages = with pkgs; [
		aspellDicts.en
		aspellDicts.eo
		aspellDicts.fr
		aspellDicts.uk

		hunspellDicts.en_GB-ize
		hunspellDicts.en_US
		hunspellDicts.fr-any
	];
}