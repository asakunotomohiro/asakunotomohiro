{ config, lib, pkgs, ... }:

{
	home.username = "asakunotomohiro";	#	←☆名前設定。
	home.homeDirectory = "/Users/asakunotomohiro";	#	←☆名前設定。
	home.stateVersion = "25.11";
	imports = [
#		./git.nix
#		./zsh.nix
#		./macvim.nix
#		./nvim.nix
#		./tmux.nix
#err		/Users/Shared/nix-common/common-packages.nix	# 管理者権限が作成した共通ファイル。
	];

	# ディレクトリ作成。
	home.activation.createDirs =
		lib.hm.dag.entryAfter [ "writeBoundary" ] ''
			mkdir -p ~/Documents/screenShots
			mkdir -p ~/.config/home-manager/
			mkdir -p ~/.config/git/
			mkdir -p ~/.config/shell/
#			mkdir -p ~/.config/ssh/
			mkdir -p ~/.vim_backup/undofile/
			mkdir -p ~/.vim_backup/sessions/
#			mkdir -p /Users/Shared/nix-common
		'';

	home.file = {
#		".zshrc".source = "./presentConfig/_zshrc";	# 現行のzsh設定ファイルを使い回す。
#		".zshrc".source = "./home.master/presentConfig/_zshrc";	# 現行のzsh設定ファイルを使い回す。
		# ※リンクファイル扱いではないため、作り直す必要がある。
		".zshrc".source = ./presentConfig/_zshrc;	# 現行のzsh設定ファイルを使い回す。
	};

#	# 共有ディレクトリにあるcommon-packages.nixへのリンクを共有ディレクトリのhome-common内に配置する。
#	home.file."/Users/Shared/nix-common/common-packages.nix".source = ../modules/common-packages.nix;
#	#	一般ユーザは、このファイルを変更できない(編集権限がないため)。

	# 当ユーザだけが使う追加パッケージ
#	home.packages = with pkgs; [
#		ruby
#	];

	# アクセシビリティは、Nixでの管理が不可能なようだ(理由は、Appleによるセキュリティ強化だと思う)。
#err	home.activation.cursorSize =
#err		config.lib.hm.dag.entryAfter [ "writeBoundary" ] ''
#err			# アクセシビリティは、rootから変更できない設定であるため、個人ユーザで実行した。
#err			$DRY_RUN_CMD defaults write com.apple.universalaccess mouseDriverCursorSize -int 3
#err	'';
# ---
#err	home.activation.cursorSize = ''
#err		$DRY_RUN_CMD defaults write com.apple.universalaccess mouseDriverCursorSize -int 3
#err	'';
# ---
#err	home.activation.cursorSize =
#err		# カーソルのサイズを設定(デフォルト1)。
#err		#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.universalaccess.mouseDriverCursorSize
#err		lib.hm.dag.entryAfter [ "writeBoundary" ] ''
#err		run defaults write com.apple.universalaccess mouseDriverCursorSize -float 2.8	# 2.5以上3以下が望ましい。
#err	'';
	# 透明度を無効
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.universalaccess.reduceTransparency
#	system.defaults.universalaccess.reduceTransparency = true;
#	universalaccess.reduceTransparency = true;
#err	home.activation.reduceTransparency =
#err		lib.hm.dag.entryAfter [ "writeBoundary" ] ''
#err		run defaults write com.apple.universalaccess reduceTransparency -bool true
#err	'';
# ---
#err	system.defaults = {
#err		universalaccess.mouseDriverCursorSize = 3;
#err	};
}
