{ pkgs, ... }:


# ユーザ個別手動作業。
#	mkdir -p ~/.config/nix-manager
#	nix run home-manager -- switch --flake .#asakunotomohiro

{
	home.username = "asakunotomohiro";	#	←☆名前設定。
	home.homeDirectory = "/Users/asakunotomohiro";	#	←☆名前設定。
	home.stateVersion = "25.11";

	programs.home-manager.enable = true;
	imports = [
		./git.nix
		./zsh.nix
		./macvim.nix
		./nvim.nix
		./tmux.nix
#		/Users/Shared/nix-common/common-packages.nix	# 管理者権限が作成した共通ファイル。
	];

	# ディレクトリ作成。
	home.activation.createDirs =
		lib.hm.dag.entryAfter [ "writeBoundary" ] ''
			mkdir -p ~/Documents/Screenshots
#作成済み			mkdir -p /Users/Shared/nix-common
		'';

	# 当ユーザだけが使う追加パッケージ
	home.packages = with pkgs; [
		ruby
	];
}
