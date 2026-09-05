{ ... }:
# ※homebrewを事前にインストールしておく必要がある。
#	https://brew.sh
#	/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
# すべてのflake.nixファイルでのビルド完了後、brewコマンドが使えないため、以下の設定が必要になる(不必要？)。
#	echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zprofile　←不要だった2026/07/08
#	eval "$(/opt/homebrew/bin/brew shellenv)"　←不要だった2026/07/08
# ※当たり前だが、個別対応するシェルファイルに直接記述するのが当たり前だろう。


# インストール済みのソフトウェアを最新版にするには、以下のコマンドを実行する。
#	brew update
#	brew upgrade ca-certificates luajit python@3.14	←☆個別ソフトウェアへのアップグレード(指定しない場合、全てのソフトウェアを対象にする)。
#	brew bundle check	←☆最新版かどうかの確認コマンド？
#		※`find . -type f -name ".Brewfile"`が見つからなければ"Error: No Brewfile found"というエラーが発生する。
#		どこにあるんだ!?

{
	# modules/homebrew.nix
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-homebrew.brews
	homebrew = {
		enable = true;
		onActivation.cleanup = "zap";
		brews = [
			# Macのシステムと深く連携する特殊なツールだけを例外的にここに記述する。
			# ※通常のCUIソフトウェアは、packages.nixファイルに記述すること。
			"mas"

			"tor"				# 通信系。
			"proxychains-ng"	# 通信系。
#			"dns2tcp"			# 通信系。
			"ykman" # ICカードやスマートカードの利用ツール(PKCS11・PKCS15など)
			"opensc"	# ICカードやスマートカードの利用ツール(PKCS11・PKCS15など)
#Linux用			"systemctl"			# ログツール。
#Linux用			"journalctl"		# ログツール。
		];

		casks = [
			# GUIソフトウェア。
			#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-homebrew.casks
			"visual-studio-code"	# 開発環境

#botu			"docker-desktop"		# 仮想環境(Intel CPUのみ？)

			"vivaldi"				# ブラウザ
			"tor-browser"			# ブラウザ
#非推奨。			"librewolf"			# ブラウザ	※Homebrewからのインストールはやめた方がいいようだ(手動インストールのみ？)。
								#			https://www.librewolf.net
								#	sudo xattr -rd com.apple.quarantine /Applications/LibreWolf.app
			"firefox"				# ブラウザ
			"google-chrome"			# ブラウザ
			"duckduckgo"			# ブラウザ
#			"chromium"				# ブラウザ	sudo xattr -rd com.apple.quarantine /Applications/Chromium.app
			"brave-browser"			# ブラウザ
			"mullvad-browser"		# ブラウザ
			"floorp"				# ブラウザ	←☆日本の学生が作成した。
			"waterfox"				# ブラウザ	←☆プライバシー重視。
			"orion"					# ブラウザ	←☆プライバシー重視。
			"ungoogled-chromium"	# ブラウザ	←☆プライバシー重視。
#old		"arc"					# ブラウザ	←☆プライバシー重視だったが、現在開発終了。

			"macvim-app"			# GUIのmac向けvimエディタ。
#古いようだ。			"goneovim"	# GUIのGo言語vimエディタ。
			"neovide-app"			# GUIのRust言語vimエディタ。
			"standard-notes"		# ノート。

#err			"bitwarden-desktop"
			"bitwarden"
			"box-drive"
			"cryptomator"
#			"evernote"
			"gpg-suite"
			"izip"
#			"atok"
#			"google-japanese-ime"	アンインストールのみがインストールされる。
			# brew install --cask google-japanese-ime@dev
#			"google-japanese-ime@dev"	アンインストールのみがインストールされる。

			"libreoffice"

			"keybase"
			"openvpn-connect"
			"protonvpn"
			"tuta-mail"
			"slack"
			"thunderbird"
		];
		masApps = {
			# AppStoreでソフトウェアの共有でリンクをコピーすることで、末尾あたりの数列を使う。
			"Xcode" = 497799835;	# 開発ソフトウェア
			"Keynote" = 361285480;	# プレゼンテーション資料作成ソフトウェア
			"Numbers" = 361304891;	# 表計算資料作成ソフトウェア
			"Pages" = 361309726;	# 文書作成ソフトウェア
			"Amazon Kindle" = 302584613;	# 電子本
			"SafeInCloud・パスワードとコード" = 883070818;	# パスワード管理ツール
#			"Zoho Vault for Safari" = id1512156331;	# パスワード管理ツール
			"CompareMerge2" = 1459748650;	# 比較ツール
#			"CotEditor" = id1024640650;	# エディタ
			"WireGuard" = 1451685025;	# 通信
		};
	};
}



# ※備忘録
#	> Warning: Skipping luajit: most recent version 2.1.1785763465 not installed
#
#	これは、古いバージョンを依存関係によって削除できなかったことによる・・・ようだ。
#
#	> brew list --versions luajit	←☆バージョン確認。
#	luajit 2.1.1785606157
#	> brew uses luajit	←☆依存関係。
#	dnsdist        fluent-bit     knot-resolver  luvit          neovim         osm2pgsql      snort          sysbench       texlive        uftrace        xplr
#	efl            instead        luaradio       mpv            nift           sile           solarus        sysdig         trafficserver  wrk
#	>
