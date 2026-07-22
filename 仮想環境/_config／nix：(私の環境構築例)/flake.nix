# 以下、非公式版Nixインストールコマンド。
#	curl --proto '=https' --tlsv1.2 -sSf -L https://install.determinate.systems/nix | sh -s -- install
#	. /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh	←☆端末再起動で必須実行になる？
#	/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"	←☆Homebrewインストール。
# 以下、Nixダーウィンファイルからビルド実施コマンド。
#	nix flake update	←☆flake.lockを更新(新しいブランチを取得)
#	date; sudo -E nix run nix-darwin -- switch --flake ~/.config/nix#asakunotomohiroMacBook-Pro; echo $?; date	←☆名前設定。
#	date; sudo -E darwin-rebuild switch --flake .#asakunotomohiroMacBook-Pro --show-trace; echo $?; date


{
	description = "My macOS asakunotomohiro";

	inputs = {
		# 以下、3種類のバージョンは合わせる必要があるようだ。
		#nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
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

	outputs = inputs@{
				self,
				nix-darwin,
				nixpkgs,
				home-manager,
			}:
	{
		# 私専用のMac用構成定義
#		darwinConfigurations."asakunotomohiroのMacBook Pro" = nix-darwin.lib.darwinSystem {	←☆名前設定。
		darwinConfigurations."asakunotomohiroMacBook-Pro" = nix-darwin.lib.darwinSystem {
			# 各モジュール(外部ファイル)内で、このflakeのinputsを自由に使えるようにする記述。
			specialArgs = {
					inherit self inputs;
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

					# 管理者ユーザー名に対して、個人の設定ファイルを紐付ける。
					home-manager.users.asakunotomohiro = import ./home.master/home.nix;	#	←☆名前設定。

					# 一般ユーザー名に対して、個人の設定ファイルを紐付ける。
#				home-manager.users.asakunotomohiro = import ./home.master/home.nix;	#	←☆名前設定。
				}
				{
					documentation = {
						# ドキュメント生成を無効化。
						enable = false;
						doc.enable = false;
						man.enable = false;
					};
				}
				{
					system.activationScripts.postActivation.text = ''
						echo "sharedPackages executed" > /tmp/sharedPackages.log
						mkdir -p /Users/Shared/nix-common
						ln -sf \
						${./modules/common-packages.nix} \
						/Users/Shared/nix-common/common-packages.nix
						'';
				}
			];
		};
#私の構想に合わず。		outputs = { self, nixpkgs, home-manager, ... }: {
#私の構想に合わず。			homeConfigurations = {
#私の構想に合わず。				# 一般ユーザー(mascot) の設定
#私の構想に合わず。				"mascot" = home-manager.lib.homeManagerConfiguration {
#私の構想に合わず。				pkgs = nixpkgs.legacyPackages.aarch64-darwin;
#私の構想に合わず。				modules = [
#私の構想に合わず。					./home.nix			# mascotの個別設定
#私の構想に合わず。					./common.nix		# 共通設定(直接ファイルを指定)
#私の構想に合わず。				];
#私の構想に合わず。			};
#私の構想に合わず。
#私の構想に合わず。				# 管理者(asakunotomohiro)の設定
#私の構想に合わず。				"asakunotomohiro" = home-manager.lib.homeManagerConfiguration {
#私の構想に合わず。					pkgs = nixpkgs.legacyPackages.aarch64-darwin;
#私の構想に合わず。					modules = [
#私の構想に合わず。						./home.nix	# adminの個別設定
#私の構想に合わず。						./common.nix		# 共通設定(全く同じファイルを指定)
#私の構想に合わず。					];
#私の構想に合わず。				};
#私の構想に合わず。			};
#私の構想に合わず。		};
	};
}