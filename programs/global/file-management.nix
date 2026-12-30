# This module is imported in `/etc/nixos/global-modules.nix`.
{ config, lib, pkgs, ... }: {
	environment.systemPackages = with pkgs; [
		# File manager.
		luciole

		# Unprivileged sandboxing tool.
		# (Here for thumbnailing support with Luciole.)
		bubblewrap

		# Simple, fast and user-friendly alternative to find.
		fd

		# Tool to get/set ATA/SATA drive parameters under Linux.
		hdparm

		# UDisks2 graphical front-end.
		gnome-disk-utility

		# Next-gen `ls` command.
		lsd

		# Disk usage analyzer with an ncurses interface.
		ncdu

		# Disc burner and project creator for Xfce.
		xfburn

		# Archiving-only formats support and utilities.
		binutils   # ar
		libarchive # libarchive

		# Compression-only formats support and utilities.
		bzip3 # bzip3
		lz4   # LZ4
		lzip  # lzip
		lzop  # lzop

		# Archiving and compression formats support and utilities.
		p7zip # gzip bzip2 LZMA xz zstd ZIP RAR 7z CAB
		dar   # DAR
		tarlz # tarlz
		unar  # unarchiver
		lhasa # LHa
		unzip # zip

		# General archiving utilities.
		dtrx        # Do The Right Extraction: A tool for taking the hassle out of extracting archives.
		file-roller # Archive manager for GNOME.

		# Thumbnailing utilities and media and font formats support.
		ffmpegthumbnailer         # General video files thumbnailing
		freetype                  # Font files
		gnome-epub-thumbnailer    # .epub .mobi
		icoextract                # Windows .ico files
		kdePackages.kimageformats # Various image formats
		kdePackages.qtsvg         # .svg
		libgsf                    # .odf
		poppler                   # .pdf
		webp-pixbuf-loader        # .webp

		# Packages providing support and tools for additional filesystems.
		e2fsprogs
		exfatprogs
		f2fs-tools
		hfsprogs
		jfsutils
		nilfs-utils
		udftools
		xfsdump
		xfsprogs

		# Thumbnailing for Krita (.kra) files.
		# https://github.com/NixOS/nixpkgs/issues/287003
		(pkgs.writeTextFile {
			name = "krita-thumbnails";
			text = ''
				[Thumbnailer Entry]
				TryExec=unzip
				Exec=sh -c "${pkgs.lib.getBin pkgs.unzip}/bin/unzip -p %i preview.png > %o"
				MimeType=application/x-krita;
			'';
			destination = "/share/thumbnailers/kra.thumbnailer";
		})

		# Thumbnailing for audio files.
		(pkgs.writeTextFile {
			name = "audio-thumbnails";
			text = ''
				[Thumbnailer Entry]
				TryExec=ffmpeg
				Exec=sh -c "${pkgs.lib.getBin pkgs.ffmpeg-full}/bin/ffmpeg -y -i %i %o -fs %s"
				MimeType=audio/mpeg
			'';
			destination = "/share/thumbnailers/ffmpegaudio.thumbnailer";
		})

		# Thumbnailing for JPEG XL files.
		(pkgs.writeShellApplication {
			name = "jxl-thumbnailer";
			runtimeInputs = [ pkgs.vips ];
			text = ''vipsthumbnail "$1" --size "$3"x"$3" --output "$2"'';
		})
		(pkgs.writeTextFile {
			name = "jxl-thumbnails";
			text = ''
				[Thumbnailer Entry]
				TryExec=jxl-thumbnailer
				Exec=jxl-thumbnailer %i %o %s
				MimeType=image/jxl;
			'';
			destination = "/share/thumbnailers/jxl.thumbnailer";
		})
	];

	# Link LSD's configuration file to the user's home directory.
	systemd.user.tmpfiles.users.${config.user.name}.rules =
	lib.optional (lib.elem pkgs.lsd config.environment.systemPackages)
	"L+ %h/.config/lsd/config.yaml - - - - /etc/nixos/programs/files/lsd.yaml";
}