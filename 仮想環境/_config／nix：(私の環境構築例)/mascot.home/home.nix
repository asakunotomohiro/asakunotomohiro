{ pkgs, ... }:
#{ config, lib, pkgs, ... }:


# ユーザ個別手動作業。
#	mkdir -p ~/.config/nix-manager

{
	home.username = "mascot";	#	←☆名前設定。
	home.homeDirectory = "/Users/mascot";	#	←☆名前設定。
#	imports = [
#		./git.nix
#		./zsh.nix
#		./macvim.nix
#		./nvim.nix
#		./tmux.nix
#	];
	imports = [
		/Users/Shared/nix-common/common-packages.nix	# 管理者権限が作成した共通ファイル。
	];

#	# mascotユーザだけが使う追加パッケージ
#	home.packages = with pkgs; [
#		go
#	];

	# ディレクトリ作成。
	home.activation.createDirs =
		lib.hm.dag.entryAfter [ "writeBoundary" ] ''
			mkdir -p ~/Documents/screenShots
#作成済み			mkdir -p /Users/Shared/nix-common
		'';

	home.stateVersion = "25.11";
	programs.home-manager.enable = true;
}
