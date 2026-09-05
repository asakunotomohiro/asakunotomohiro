# このファイルは、以下に配置する。
#	~/.config/home-manager/flake.nix　←ここに配置するのがいいのだろう。
#	~/.config/home-manager/home.nix　←ここに配置するのがいいのだろう。
# また、これがmascotユーザのの環境を独立して管理する責任者ファイルとなる。

# ユーザ個別手動作業。
#	mkdir -p ~/.config/home-manager
#	cd /Users/Shared/memo/home.mascot
#	. /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh
#	date; nix run home-manager -- switch --flake .#mascot; echo $?; date
#	echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zprofile
#	. ~/.zprofile
#	nix profile install nixpkgs#darwin-rebuild

#{
#	nixpkgs.config.permittedInsecurePackages = [
#		"electron-39.8.10"
#	];
#}
{
	description = "My macOS mascot";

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
		homeConfigurations."mascot" = home-manager.lib.homeManagerConfiguration {
			pkgs = nixpkgs.legacyPackages.aarch64-darwin;	# Apple Silicon

			modules = [
						./home.nix
				];
		};
	};

}
