{ pkgs, inputs, self, config, ... }:

let
	homeMAIN = "$HOME/.config/nix-darwin/home.main/";
	homeMASCOT = "$HOME/.config/nix-darwin/home.mascot/";
	homeGUEST = "$HOME/.config/nix-darwin/home.guest/";
in
{
	# 実行時のログインユーザ名
	system.primaryUser = "asakunotomohiro";

	# flake.nixでのシステム共通の設定をここに移行。
	nix.enable = false;
#		#services.nix-daemon.enable = true;	←☆これは、Nixをバックグラウンドで動かして、運用を任せるコード。
#		#⇒現在は、"nix.enable = true;"にて、代替するのが最新のやり方。
#		#私は、"Determinate Nix Installer"にてNixをインストールしているため、"nix.enable = false;"にしている(上記)。

	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.configurationRevision
#最悪設定⇒	system.configurationRevision = null;	# flake.nix側で管理しない場合はnull、または引数でselfを渡して処理
	system.configurationRevision = self.rev or self.dirtyRev or null;	# Git管理にNix変更をバージョン管理として紐付ける。

#err	services.torProxy.enable = true;
#err	services.tor.client.transparentProxy.enable = true;
#err	services.tor.client = {
#err		enable = true;
#err		transparentProxy.enable = true;
#err	};
#err	services.tor = {	# NixOS専用モジュール(公式曰く、"高度な知識がない限り推奨されない"とのこと)。
#err		enable = true;
#err		client.enable = true;
#err		settings = {
#err			VirtualAddrNetworkIPv4 = "10.192.0.0/10";
#err			AutomapHostsOnResolve = true;
#err			TransPort = "127.0.0.1:9040";
#err			DNSPort = "127.0.0.1:5353";
#err		};
#err	};

	# ユーザのシステム登録

	#	※ホームディレクトリを指定	↓☆Mac全体の管理者としてNix管理するために意味があるコード。
	users.users.asakunotomohiro.home = "/Users/asakunotomohiro";

	users.users.asakunotomohiro = {
#以下を定義できなくなる→		home = "/Users/asakunotomohiro";
#					home = "/Users/asakunotomohiro";
					home.username = "/Users/asakunotomohiro";
					home.homeDirectory = "/Users/asakunotomohiro";
					home.stateVersion = "25.11";
					home.programs.home-manager.enable = true;
#home-manager管理下での実行→		activation.createDirs =
##						lib.hm.dag.entryAfter [ "writeBoundary" ] ''
#						config.lib.hm.dag.entryAfter [ "writeBoundary" ] ''
##							mkdir -p ~/Documents/screenShots;
#							mkdir -p "${config.home.homeDirectory}/Documents/screenShots"
#							mkdir -p "${config.home.homeDirectory}/.config/home-manager/"
#							mkdir -p "${config.home.homeDirectory}/.config/git/"
#							mkdir -p "${config.home.homeDirectory}/.config/shell/"
#							mkdir -p "${config.home.homeDirectory}/.vim_backup/undofile/"
#							mkdir -p "${config.home.homeDirectory}/.vim_backup/sessions/"
#						'';
#					home.nixpkgs.config.allowUnfree = true;
					home.nixpkgs.config.allowUnfreePredicate =
						pkg:
							builtins.elem
								(pkgs.lib.getName pkg)
								[
								# ※許可できるのはCUIのみであり、GUIは許可できない(許可してもインストールが弾かれる)。
									# プログラミング言語。
									"rustc"
									"cargo"

									# 開発環境。
									"arduino-ide"
									"android-studio"
									"claude"
									"eclipse-ide"
									"netbeans"
									"visual-studio-code"

									# 仮想環境。
									"vagrant-vmware-utility"
									"virtualbox"

									# ツール。
									"cryptomator"
									"evernote"
									"youtube-to-mp3"

									# オフィス。
									"libreoffice"

									# エディタ。
									"coteditor"
									"neovide-app"
									"obsidian"

									# 通信系。
									"twingate"
									"surfshark"
									"nordvpn"
									"aviatrix-vpn-client"
									"adguard-vpn"
									"cyberghost-vpn"
									"expressvpn"
									"private-internet-access"
									"privadovpn"
									"proton-mail-bridge"
									"proton-meet"
									"windows-app"
								];
				};

	users.users.mascot = {
				home.username = "/Users/mascot";
				home.homeDirectory = "/Users/mascot";
				home.stateVersion = "25.11";
				home.programs.home-manager.enable = true;
				home.activation.createDirs =
					config.lib.hm.dag.entryAfter [ "writeBoundary" ] ''
						mkdir -p "${config.home.homeDirectory}/Documents/Screenshots"
						mkdir -p "${config.home.homeDirectory}/.config/home-manager/"
						mkdir -p "${config.home.homeDirectory}/.config/git/"
						mkdir -p "${config.home.homeDirectory}/.config/shell/"
						mkdir -p "${config.home.homeDirectory}/.vim_backup/undofile/"
						mkdir -p "${config.home.homeDirectory}/.vim_backup/sessions/"
					'';
#				home.nixpkgs.config.allowUnfree = true;
				home.nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (pkgs.lib.getName pkg) [
					# ※許可できるのはCUIのみであり、GUIは許可できない(許可してもインストールが弾かれる)。
					"rustc"
					"cargo"
	
					"arduino-ide"
					"android-studio"
					"claude"
					"eclipse-ide"
					"netbeans"
					"visual-studio-code"	# 開発環境
	
					"vagrant-vmware-utility"
					"virtualbox"
	
					"cryptomator"
					"evernote"
	
					"libreoffice"
	
					"coteditor"
					"neovide-app"
					"obsidian"
	
					"twingate"
					"surfshark"
					"nordvpn"
					"aviatrix-vpn-client"
					"adguard-vpn"
					"cyberghost-vpn"
					"expressvpn"
					"private-internet-access"
					"privadovpn"
					"proton-mail-bridge"
					"proton-meet"
					"windows-app"
					"youtube-to-mp3"
				];
				home.packages = with pkgs; [
					arduino-ide
					android-studio
					prismlauncher
				];
			};
	#	そして、flake.nixファイルに記述するのは適切で無く、ここの("hosts/macbook.nix")ファイルに記述するのが適切。

	# 他の共通モジュール(フォルダ内のファイル群)をここでまとめて呼び出す。
	imports = [
		../modules/system.nix
#		../modules/packages.nix	←☆他ユーザとの共通化として使うため、ここでは実行不要。
#		../modules/common-packages.nix	# ここでの実行が必要だった。
		../modules/packages.nix		# Nix-darwinソフトウェア管理。
		../modules/homebrew.nix		# Homebrewソフトウェア管理。
#		../modules/programsMAS.nix	# AppStoreソフトウェア管理　←使い方がわからないため、Homebrew.nixで対応している。

		../security/security.nix

		# 以下、個別のソフトウェア設定(Mac端末限定)。
		#	※システム設定-->プライバシーとセキュリティ-->フルアクセス-->ターミナル-->許可する必要がある。
		../software/safari.nix
		../software/terminal.nix
	];


		# === 共有ディレクトリの作成と権限設定 ===

		# ディレクトリごとコピー。
		system.activationScripts.postActivation.text = ''
			# -------------------------------------------------------
			# 所有者の設定
			# -------------------------------------------------------
#			set -eux
#			sudo -E chown -R root:sharedread ${../home.main}
#			sudo -E chown -R root:sharedread ${../home.mascot}
#			sudo -E chown -R root:admin      ${../home.guest}
#			sudo -E chown root:sharedread ${../home.main}
#			sudo -E chown root:sharedread ${../home.mascot}
#			sudo -E chown root:admin      ${../home.guest}
#			sudo -E chown -R root:sharedread "${homeMAIN}"
#			sudo -E chown -R root:sharedread "${homeMASCOT}"
#			sudo -E chown -R root:admin      "${homeGUEST}"
#			sudo -E chown -R root:sharedread "${config.system.primaryUserHome}/.config/nix-darwin/home.main/"
#			sudo -E chown -R root:sharedread "${config.system.primaryUserHome}/.config/nix-darwin/home.mascot/"
#			sudo -E chown -R root:admin      "${config.system.primaryUserHome}/.config/nix-darwin/home.guest/"

			# -------------------------------------------------------
			# 権限の設定(chmod)
			# -------------------------------------------------------
			# 750 (rwxr-x---): 所有者(root)=フル、グループ(sharedread)=読み+実行、その他=不可
#			sudo -E chmod -R 750 ${../home.main}
#			sudo -E chmod -R 750 ${../home.mascot}
#			sudo -E chmod -R 770 ${../home.main}
#			sudo -E chmod -R 770 ${../home.mascot}
#			sudo -E chmod -R 770 "${homeMAIN}"
#			sudo -E chmod -R 770 "${homeMASCOT}"
#			sudo -E chmod -R 770 "${config.system.primaryUserHome}/.config/nix-darwin/home.main/"
#			sudo -E chmod -R 770 "${config.system.primaryUserHome}/.config/nix-darwin/home.mascot/"

			# 755 (rwxr-xr-x): 全員が読み取り+実行(ディレクトリに入れる)
#			sudo -E chmod -R 754 ${../home.guest}
#			sudo -E chmod -R 754 "${homeGUEST}"
#			sudo -E chmod -R 754 "${config.system.primaryUserHome}/.config/nix-darwin/home.guest/"

			# -------------------------------------------------------
			# ディレクトリコピー。
			# -------------------------------------------------------
			mainDIR="/Users/Shared/memo/home.main"
			mascotDIR="/Users/Shared/memo/home.mascot"
			guestDIR="/Users/Shared/memo/home.guest"

#			echo "copy script executed" >&2
			mkdir -p /Users/Shared/memo

			if [ -d "$mainDIR" ]; then
#				echo "${homeMAIN}"
#				echo "ディレクトリが存在します: $DIR"
#				sudo rm -rf "$mainDIR"
#				sudo -E rm -rf "$mainDIR"
				rm -rf "$mainDIR"
#			else
#				echo "ディレクトリが存在しません: $DIR"
			fi
			cp -Rp "${config.system.primaryUserHome}/.config/nix-darwin/home.main/" "$mainDIR"

			if [ -d "$mascotDIR" ]; then
#				echo "ディレクトリが存在します: $DIR"
#				sudo -E rm -rf "$mascotDIR"
				rm -rf "$mascotDIR"
#			else
#				echo "ディレクトリが存在しません: $DIR"
			fi
			cp -Rp "${config.system.primaryUserHome}/.config/nix-darwin/home.mascot/" "$mascotDIR"

			if [ -d "$guestDIR" ]; then
#				echo "ディレクトリが存在します: $DIR"
#				sudo -E rm -rf "$guestDIR"
				rm -rf "$guestDIR"
#			else
#				echo "ディレクトリが存在しません: $DIR"
			fi
			cp -Rp "${config.system.primaryUserHome}/.config/nix-darwin/home.guest/" "$guestDIR"

			# -------------------------------------------------------
			# 所有者の設定
			# -------------------------------------------------------
#			set -eux
#			sudo -E chown -R root:sharedread "${config.system.primaryUserHome}/.config/nix-darwin/home.main/"
#			sudo -E chown -R root:sharedread "${config.system.primaryUserHome}/.config/nix-darwin/home.mascot/"
#			sudo -E chown -R root:admin      "${config.system.primaryUserHome}/.config/nix-darwin/home.guest/"
			sudo -E chown -R root:sharedread "$mainDIR"
			sudo -E chown -R root:sharedread "$mascotDIR"
			sudo -E chown -R root:admin      "$guestDIR"

			# -------------------------------------------------------
			# 権限の設定(chmod)
			# -------------------------------------------------------
			# 750 (rwxr-x---): 所有者(root)=フル、グループ(sharedread)=読み+実行、その他=不可
#			sudo -E chmod -R 770 "${config.system.primaryUserHome}/.config/nix-darwin/home.main/"
#			sudo -E chmod -R 770 "${config.system.primaryUserHome}/.config/nix-darwin/home.mascot/"
			sudo -E chmod -R 770 "$mainDIR"
			sudo -E chmod -R 770 "$mascotDIR"

			# 755 (rwxr-xr-x): 全員が読み取り+実行(ディレクトリに入れる)
#			sudo -E chmod -R 754 "${config.system.primaryUserHome}/.config/nix-darwin/home.guest/"
			sudo -E chmod -R 754 "$guestDIR"
		'';

#err		services.tor.client = {
#err			enable = true;
#err			transparentProxy.enable = true;
#err		};
}
