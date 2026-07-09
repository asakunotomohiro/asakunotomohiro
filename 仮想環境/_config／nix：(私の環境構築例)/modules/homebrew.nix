{ ... }:
# ※homebrewを事前にインストールしておく必要がある。
#	https://brew.sh
#	/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
# すべてのflake.nixファイルでのビルド完了後、brewコマンドが使えないため、以下の設定が必要になる(不必要？)。
#	echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zprofile　←不要だった2026/07/08
#	eval "$(/opt/homebrew/bin/brew shellenv)"　←不要だった2026/07/08
# ※当たり前だが、個別対応するシェルファイルに直接記述するのが当たり前だろう。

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
			"goneovim"	# GUIのGo言語vimエディタ。
		];
	};
}