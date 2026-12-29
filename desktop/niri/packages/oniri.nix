# This package is invoked in `/etc/nixos/desktop/niri/niri.nix`.
{
	lib,
	rustPlatform,
	fetchFromGitHub,
	installShellFiles
}:

rustPlatform.buildRustPackage (finalAttrs: {
	pname = "oniri";
	version = "1.3.13";

	src = fetchFromGitHub {
		owner = "Antiz96";
		repo = "oniri";
		tag = "v${finalAttrs.version}";
		hash = "sha256-ORVsBZ4sDUpVUd0kkQJBK0j/587dy4lAoBii2TRBmPY=";
	};

	cargoHash = "sha256-ZXayMsaQZoGwywWYjaXDW7RdMlfPwl4WuJNAseqd5Ak=";

	nativeBuildInputs = [
		installShellFiles
	];

	postInstall = ''
		$out/bin/oniri manual > oniri.1
		installManPage oniri.1

		$out/bin/oniri completion bash > oniri.bash
		$out/bin/oniri completion fish > oniri.fish
		$out/bin/oniri completion zsh > oniri.zsh

		installShellCompletion \
			--bash oniri.bash \
			--fish oniri.fish \
			--zsh oniri.zsh
	'';

	meta = {
		description = "Automatically maximize the only window of a Niri workspace";
		homepage = "https://github.com/Aniz96/oniri";
		changelog = "https://github.com/Antiz96/oniri/blob/v${finalAttrs.version}/CHANGELOG.md";
		license = lib.licenses.gpl3Plus;
		platforms = lib.platforms.linux;
		mainProgram = "oniri";
	};
})