# このファイルは、以下に配置する。
#	~/.config/home-manager/flake.nix
# また、これがasakunotomohiroユーザのの環境を独立して管理する責任者ファイルとなる。

#	nix run home-manager/master -- init	←☆これを実行することで、home-managerコマンドが使えるようになる？
#							~/.config/home-managerディレクトリに今回のファイルを配置する。

# ファイル修正が必要ならば、そのあとで、以下を実行する。
#	. /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh	←☆端末再起動で必須実行になる？
#	cd ~/.config/home-manager
#	cd /Users/Shared/memo/home.main
#	date; sudo -E /run/current-system/sw/bin/darwin-rebuild switch --flake .#asakunotomohiroMacBook-Pro --show-trace; echo $?; date
#	date; nix run home-manager -- switch --flake .#asakunotomohiro; echo $?; date	←☆これを実行する。
#	date; nix run home-manager -- switch --flake ~/.config/home-manager#asakunotomohiro; echo $?; date;	←☆失敗する。
#	nix profile install nixpkgs#darwin-rebuild
#
#	date; home-manager switch --flake .#asakunotomohiro; echo $?; date	←☆コマンドが見つからない。

#	$ nix run home-manager/release-26.05 -- --version
#	26.05-pre
#	$ nix run home-manager -- --version 
#	26.11-pre
#	$

#不要？			#	curl --proto '=https' --tlsv1.2 -sSf -L https://install.determinate.systems/nix | sh -s -- install
#不要？			# 以下、Nixダーウィンファイルからビルド実施コマンド。
#不要？			#	nix flake update	←☆flake.lockを更新(新しいブランチを取得)
#不要？			#	sudo -E nix run nix-darwin -- switch --flake ~/.config/nix#asakunotomohiroMacBook-Pro

{
	description = "My macOS asakunotomohiro";

	inputs = {
		# 以下、3種類のバージョンは合わせる必要があるようだ。
		nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.11";

		nix-darwin = {
			url = "github:nix-darwin/nix-darwin/nix-darwin-25.11";
			inputs.nixpkgs.follows = "nixpkgs";
		};

		home-manager = {
			url = "github:nix-community/home-manager/release-25.11";
			inputs.nixpkgs.follows = "nixpkgs";
		};
	};

	outputs = {
				nixpkgs,
				home-manager,
			... }: {
		homeConfigurations."asakunotomohiro" = home-manager.lib.homeManagerConfiguration {
			pkgs = nixpkgs.legacyPackages.aarch64-darwin;	# Apple Silicon

			modules = [
						./home.nix
				];
		};
	};
}
