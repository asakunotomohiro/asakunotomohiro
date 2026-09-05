# 以下、非公式版Nixインストールコマンド。
#	curl --proto '=https' --tlsv1.2 -sSf -L https://install.determinate.systems/nix | sh -s -- install
#	. /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh	←☆端末再起動で必須実行になる？
#	/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"	←☆Homebrewインストール。
# 以下、Nixダーウィンファイルからビルド実施コマンド。
#	nix flake update	←☆flake.lockを更新(新しいブランチを取得)
#	date; sudo -E darwin-rebuild switch --flake .#asakunotomohiroMacBook-Pro --show-trace; echo $?; date
#	date; sudo -E nix run nix-darwin -- switch --flake .#asakunotomohiroMacBook-Pro; echo $?; date
#	date; sudo -E nix run nix-darwin -- switch --flake ~/.config/nix-darwin#asakunotomohiroMacBook-Pro; echo $?; date
#	date; sudo -E nix run nix-darwin -- switch --flake ~/.config/nix-darwin#"asakunotomohiroMacBook-Pro"; echo $?; date
# 最新化。
#	nix flake lock --update-input nixpkgs
#	nix flake update	←☆こっち？


# ●ユーザとグループ
#		ユーザ名：asakunotomohiro
#		ユーザ名：mascot
#		ユーザ名：ゲストユーザ
#		グループ名：sharedread

{
	description = "My macOS asakunotomohiro";

	inputs = {
		# 以下、3種類のバージョンは合わせる必要があるようだ。
		#nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
		#nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
		nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.11";

		nix-darwin = {
			url = "github:nix-darwin/nix-darwin/nix-darwin-25.11";
			inputs.nixpkgs.follows = "nixpkgs";
		};
#		darwin.url = "github:LnL7/nix-darwin";	# ？？？

		home-manager = {
#			url = "github:nix-community/home-manager";
			url = "github:nix-community/home-manager/release-25.11";
			inputs.nixpkgs.follows = "nixpkgs";
		};

#err		nixvim.url = "github:nix-community/nixvim";
		nixvim = {
			url = "github:nix-community/nixvim";
			inputs.nixpkgs.follows = "nixpkgs";
		};
	};

	outputs = inputs@{
				self,
				nix-darwin,
				nixpkgs,
				home-manager,
				nixvim,
			}:
	{
		# 私専用のMac用構成定義
#		darwinConfigurations."asakunotomohiroのMacBook Pro" = nix-darwin.lib.darwinSystem {
		darwinConfigurations."asakunotomohiroMacBook-Pro" = nix-darwin.lib.darwinSystem {
			# 各モジュール(外部ファイル)内で、このflakeのinputsを自由に使えるようにする記述。
			specialArgs = {
					inherit self inputs;
				};

			modules = [
				# 端末のメイン設計図(ここから"modules/"の各種設定が呼び出される)。
				./hosts/macbook.nix

				# home-managerをnix-darwinのシステムの一部として組み込むためのプラグイン。
				home-manager.darwinModules.home-manager
				{
					# システム全体のパッケージと、ユーザー個人のパッケージを綺麗に調和させる設定。
#					home-manager.useGlobalPkgs = true;
					home-manager.useGlobalPkgs = false;	# 各ユーザーが独立したpkgsを管理する？
					home-manager.useUserPackages = true;
					home-manager.backupFileExtension = "backup";

#err					home-manager.sharedModules = "nixvim.homeModules.nixvim";
#					home-manager.sharedModules = nixvim.homeModules.nixvim;

					# 管理者ユーザー名に対して、個人の設定ファイルを紐付ける。
					home-manager.users.asakunotomohiro = import ./home.master/home.nix;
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
#							mkdir -p /Users/Shared/nix-common
#							ln -sf \
#								${./modules/common-packages.nix} \
#								/Users/Shared/nix-common/common-packages.nix
							mkdir -p /Users/Shared/memo
							ln -sf \
								${./home.guest/presentConfig/guestMemo.md} \
								/Users/Shared/memo/guestMemo.md
							ln -sf \
								"${./resources}/defaults read一覧.txt" \
								/Users/Shared/memo/"defaults read一覧.txt"
							ln -sf \
								"${./resources}/defaults write一覧.txt"  \
								/Users/Shared/memo/"defaults write一覧.txt"
						'';
#err				services.tor.client = {
#err					enable = true;
#err					transparentProxy.enable = true;
#err				};
				}
			];
		};
	};
}
