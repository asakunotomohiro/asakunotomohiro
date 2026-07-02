{ ... }:

{
# modules/homebrew.nix
#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-homebrew.brews
homebrew = {
	enable = true;
	onActivation.cleanup = "zap";
	brews = [
		# Macのシステムと深く連携する特殊なツールだけを例外的にここに記述する。
		# ※通常のCUIソフトウェアは、packages.nixファイルに記述すること。
		"mas"
	];

	casks = [
		# GUIソフトウェア。
		#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-homebrew.casks
		"visual-studio-code"	# 開発環境
		"docker-desktop"	# 仮想環境
		"firefox"	# ブラウザ
		"google-chrome"	# ブラウザ
		"macvim-app"	# GUIのmac向けvimエディタ。
#		"neovim"	# GUIのvimエディタ。
		"goneovim"	# GUIのGo言語vimエディタ。
	];
};
}