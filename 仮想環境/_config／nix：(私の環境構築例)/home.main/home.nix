{ pkgs, ... }:


# ユーザ個別手動作業。
#	mkdir -p ~/.config/home-manager;
#	date; nix run home-manager -- switch --flake .#asakunotomohiro; echo $?; date;

{
	home.username = "asakunotomohiro";	#	←☆名前設定。
	home.homeDirectory = "/Users/asakunotomohiro";	#	←☆名前設定。
	home.stateVersion = "25.11";

	programs.home-manager.enable = true;
#	programs.zsh.enable = true;
#	programs.tmux.enable = true;	#	←☆tmuxコマンドで使えるようになる。
#	programs.git.enable = true;

#	imports = [
#		./git.nix
#		./zsh.nix
#		./macvim.nix
#		./nvim.nix
#		./tmux.nix
##		/Users/Shared/nix-common/common-packages.nix	# 管理者権限が作成した共通ファイル。
#	];

	# 当ユーザだけが使う追加パッケージ
	home.packages = with pkgs; [
#例		ruby
	];
}
