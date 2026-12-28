{ config, lib, ... }: { boot = {
	# Enable the Plymouth boot splash screen.
	plymouth.enable = true;

	# Make booting more "quiet" to allow Plymouth to display cleanly.
	consoleLogLevel = lib.mkIf config.boot.plymouth.enable 0;
	kernelParams = lib.optionals config.boot.plymouth.enable [
		"quiet"
		"udev.log_level=3"
		"systemd.show_status=auto"
	];
}; }