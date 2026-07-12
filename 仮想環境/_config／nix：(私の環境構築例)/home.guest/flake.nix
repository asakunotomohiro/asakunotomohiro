# このファイルは、以下に配置する。
#	~/.config/nix-manager/flake.nix
# また、これがmascotユーザのの環境を独立して管理する責任者ファイルとなる。

# ファイル修正が必要ならば、そのあとで、以下を実行する。
#	cd ~/.config/nix-manager
#	nix run home-manager -- switch --flake .#guest

{
	description = "My macOS guest";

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
		homeConfigurations."guest" = home-manager.lib.homeManagerConfiguration {
			pkgs = nixpkgs.legacyPackages.aarch64-darwin;	# Apple Silicon

			modules = [
						./home.nix
				];
		};
	};

};