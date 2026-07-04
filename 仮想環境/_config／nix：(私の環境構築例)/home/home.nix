{ config, lib, pkgs, ... }:

{
	home.username = "asakunotomohiro";
	home.homeDirectory = "/Users/asakunotomohiro";
	home.stateVersion = "25.11";
	imports = [
		./git.nix
		./zsh.nix
		./nvim.nix
	];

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
	home.activation.cursorSize =
		# カーソルのサイズを設定(デフォルト1)。
		#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.universalaccess.mouseDriverCursorSize
		lib.hm.dag.entryAfter [ "writeBoundary" ] ''
		run defaults write com.apple.universalaccess mouseDriverCursorSize -int 2.8	# 2.5以上3以下が望ましい。
	'';
	# 透明度を無効
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.universalaccess.reduceTransparency
#	system.defaults.universalaccess.reduceTransparency = true;
#	universalaccess.reduceTransparency = true;
	home.activation.reduceTransparency =
		lib.hm.dag.entryAfter [ "writeBoundary" ] ''
		run defaults write com.apple.universalaccess reduceTransparency true
	'';
# ---
#err	system.defaults = {
#err		universalaccess.mouseDriverCursorSize = 3;
#err	};
}
