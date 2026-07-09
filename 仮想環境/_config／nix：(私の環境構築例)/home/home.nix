{ config, lib, pkgs, ... }:

{
	home.username = "asakunotomohiro";	#	←☆名前設定。
	home.homeDirectory = "/Users/asakunotomohiro";	#	←☆名前設定。
	home.stateVersion = "25.11";
	imports = [
		./git.nix
		./zsh.nix
		./macvim.nix
		./nvim.nix
		./tmux.nix
	];

	# ディレクトリ作成。
	home.activation.createDirs =
		lib.hm.dag.entryAfter [ "writeBoundary" ] ''
			mkdir -p ~/Documents/Screenshots
		'';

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
