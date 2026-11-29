{
	lib,
	rustPlatform,
	fetchFromGitHub,
	installShellFiles,
	scdoc,
}:

rustPlatform.buildRustPackage (finalAttrs: {
	pname = "oniri";
	version = "1.3.11";

	src = fetchFromGitHub {
		owner = "Antiz96";
		repo = "oniri";
		tag = "v${finalAttrs.version}";
		hash = "sha256-cFyjLzpSJ5FqH5Y0j5jK1ajUJEs8Gm5dqzoDN0fEKaE=";
	};

	cargoHash = "sha256-ekE7PW5fXRS538qVxi97F+nbjBPQ+bmymYNMkB3hc10=";

	nativeBuildInputs = [
		installShellFiles
		scdoc
	];

	postInstall = ''
		scdoc < doc/man/oniri.1.scd > oniri.1
		installManPage oniri.1

		installShellCompletion \
			--bash res/completions/oniri.bash \
			--fish res/completions/oniri.fish \
			--zsh res/completions/oniri.zsh
	'';

	meta = {
		description = "Automatically maximize th only window of a Niri workspace";
		hoempage = "https://github.com/Aniz96/oniri";
		changelog = "https://github.com/Antiz96/oniri/blob/v${finalAttrs.version}/CHANGELOG.md";
		license = lib.licenses.gpl3Plus;
		platforms = lib.platforms.linux;
		mainProgram = "oniri";
	};
})