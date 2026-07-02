{
	description = "My macOS";

	inputs = {
		nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
		#nix-darwin.url = "github:nix-darwin/nix-darwin/master";
		#nix-darwin.inputs.nixpkgs.follows = "nixpkgs";

		nix-darwin = {
			url = "github:nix-darwin/nix-darwin";
			inputs.nixpkgs.follows = "nixpkgs";
		};

		home-manager = {
			url = "github:nix-community/home-manager";
			inputs.nixpkgs.follows = "nixpkgs";
		};
	};

	outputs = inputs@{
				self,
				nix-darwin,
				nixpkgs,
				home-manager,
			}:
#	let
#	configuration = { pkgs, ... }: {
#
#		nix.enable = false;
##		services.nix-daemon.enable = true;	←☆これは、Nixをバックグラウンドで動かして、運用を任せるコード。
#		# ⇒現在は、"nix.enable = true;"にて、代替するのが最新のやり方。
#		# 私は、"Determinate Nix Installer"にてNixをインストールしているため、"nix.enable = false;"にしている(上記)。
#
#		# Set Git commit hash for darwin-version.
#		system.configurationRevision = self.rev or self.dirtyRev or null;
#
#		# ホームディレクトリを指定	↓☆Mac全体の管理者としてNix管理するために意味があるコード。
##		users.users.asakunotomohiro.home = "/Users/asakunotomohiro";
#		# しかし、このファイルに記述するのは適切で無く、"hosts/macbook.nix"ファイルに記述するのが適切。
#
#	};
#	in
#	{
#		# Build darwin flake using:
#		# $ darwin-rebuild build --flake . #asakunotomohirono
#		darwinConfigurations."asakunotomohiro" = nix-darwin.lib.darwinSystem {
#			modules = [ configuration ];
#		};
#	};
	{
	# 私専用のMac用構成定義
#	darwinConfigurations."asakunotomohiroのMacBook Pro" = nix-darwin.lib.darwinSystem {
	darwinConfigurations."asakunotomohironoMacBook-Pro" = nix-darwin.lib.darwinSystem {
		# 各モジュール(外部ファイル)内で、このflakeのinputsを自由に使えるようにする記述。
		specialArgs = {
				inherit inputs;
			};

		modules = [
			# 1. 端末のメイン設計図(ここから"modules/"の各種設定が呼び出される)。
			./hosts/macbook.nix

			# 2. home-managerをnix-darwinのシステムの一部として組み込むためのプラグイン。
			home-manager.darwinModules.home-manager
			{
				# システム全体のパッケージと、ユーザー個人のパッケージを綺麗に調和させる設定。
				home-manager.useGlobalPkgs = true;
				home-manager.useUserPackages = true;

				# 一般ユーザー名に対して、個人の設定ファイルを紐付ける。
				home-manager.users.asakunotomohiro = import ./home/home.nix;
			}
		];
	};
};}