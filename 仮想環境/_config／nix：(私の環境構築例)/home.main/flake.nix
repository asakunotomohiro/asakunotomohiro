# このファイルは、以下に配置する。
#	~/.config/home-manager/flake.nix
# また、これがasakunotomohiroユーザのの環境を独立して管理する責任者ファイルとなる。

# ファイル修正が必要ならば、そのあとで、以下を実行する。
#	cd ~/.config/home-manager
#	. /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh	←☆端末再起動で必須実行になる？
#	date; nix run home-manager -- switch --flake .#asakunotomohiro; echo $?; date

#不要？			#	curl --proto '=https' --tlsv1.2 -sSf -L https://install.determinate.systems/nix | sh -s -- install
#不要？			# 以下、Nixダーウィンファイルからビルド実施コマンド。
#不要？			#	nix flake update	←☆flake.lockを更新(新しいブランチを取得)
#不要？			#	sudo -E nix run nix-darwin -- switch --flake ~/.config/nix#asakunotomohiroMacBook-Pro	←☆名前設定。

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

	# 以下、遺物。
#	outputs = inputs@{
#				self,
#				nix-darwin,
#				nixpkgs,
#				home-manager,
#			}:
#	{
#	# 私専用のMac用構成定義
##	darwinConfigurations."asakunotomohiroのMacBook Pro" = nix-darwin.lib.darwinSystem {	←☆名前設定。
#	darwinConfigurations."asakunotomohiroMacBook-Pro" = nix-darwin.lib.darwinSystem {
#		# 各モジュール(外部ファイル)内で、このflakeのinputsを自由に使えるようにする記述。
#		specialArgs = {
#				inherit self inputs;
#			};
#
#		modules = [
#			# 1. 端末のメイン設計図(ここから"modules/"の各種設定が呼び出される)。
#			./hosts/macbook.nix
#
#			# 2. home-managerをnix-darwinのシステムの一部として組み込むためのプラグイン。
#			home-manager.darwinModules.home-manager
#			{
#				# システム全体のパッケージと、ユーザー個人のパッケージを綺麗に調和させる設定。
#				home-manager.useGlobalPkgs = true;
#				home-manager.useUserPackages = true;
#
#				# 一般ユーザー名に対して、個人の設定ファイルを紐付ける。
#				home-manager.users.asakunotomohiro = import ./home/home.nix;	#	←☆名前設定。
#			}
#			{
#				documentation = {
#					# ドキュメント生成を無効化。
#					enable = false;
#					doc.enable = false;
#					man.enable = false;
#				};
#			}
#		];
#	};
}
