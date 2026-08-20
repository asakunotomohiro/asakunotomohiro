#{ pkgs, ... }:
{ config, lib, pkgs, ... }:


{
	# home-manager標準設定。
	home.username = "mascot";	#	←☆名前設定。
	home.homeDirectory = "/Users/mascot";	#	←☆名前設定。
	home.stateVersion = "25.11";

	programs.home-manager.enable = true;
	programs.zsh.enable = true;
	programs.tmux.enable = true;	#	←☆tmuxコマンドで使えるようになる。
	programs.git.enable = true;
#err		homebrew.enable = true;

	home.file = {
		".zshrc".source = "../home.mascot/presentConfig/_zshrc";	# 現行のzsh設定ファイルを使い回す。
	};


#	# mascotユーザだけが使う追加パッケージ
#	home.packages = with pkgs; [
#		duti
#		go
#	];
#	nixpkgs = {
#		config = {
#			permittedInsecurePackages = [
#				"electron-39.8.10"	#	←☆古いバージョンを許容するためのバージョン指定設定。
#			];
#		};
#	};
	# パッケージ(当ユーザ特有)。
	home.packages = with pkgs; [
#err		rust
#		rustc
#		cargo

#インストール済み。		vivaldi
#インストール済み。		tor-browser
#インストール済み。		duckduckgo	# nix eval nixpkgs#duckduckgo.meta.license
#インストール済み。		chromium
#インストール済み。		brave-browser	# nix eval nixpkgs#brave-browser.meta.license
#インストール済み。		mullvad-browser

		arduino-ide
		android-studio
#		claude		# nix eval nixpkgs#claude.meta.license
#		eclipse-ide	# nix eval nixpkgs#eclipse-ide.meta.license
#		netbeans

#インストール済み。		docker-desktop
#		vagrant-vmware-utility	# nix eval nixpkgs#vagrant-vmware-utility.meta.license
#		virtualbox

#インストール済み。		bitwarden-desktop
#インストール済み。		box-drive	# nix eval nixpkgs#box-drive.meta.license
#		cryptomator
#		evernote	# nix eval nixpkgs#evernote.meta.license
#インストール済み。		gpg-suite	# nix eval nixpkgs#gpg-suite.meta.license
#インストール済み。		izip		# nix eval nixpkgs#izip.meta.license
#インストール済み。		atok		# nix eval nixpkgs#atok.meta.license

#インストール済み。		libreoffice

#		coteditor	# nix eval nixpkgs#coteditor.meta.license
#		neovide-app	# nix eval nixpkgs#neovide-app.meta.license
#インストール済み。		macvim-app
#インストール済み。		standard-notes
#		obsidian

#		twingate
#		surfshark
#		nordvpn
#		aviatrix-vpn-client
#		adguard-vpn
#		cyberghost-vpn
#		expressvpn
#		private-internet-access
#		privadovpn
#インストール済み。		keybase
#インストール済み。		openvpn-connect
#		proton-mail-bridge
#		proton-meet
#インストール済み。		protonvpn
#インストール済み。		tuta-mail
#インストール済み。		slack
#インストール済み。		thunderbird
#		windows-app
#		youtube-to-mp3

#err		minecraft
		prismlauncher

#		omnifocus
#		omnigraffle
#		omniplan
	];


#	homebrew = {
#		enable = true;
#		onActivation.cleanup = "zap";
#		brews = [
#			# Macのシステムと深く連携する特殊なツールだけを例外的にここに記述する。
#			# ※通常のCUIソフトウェアは、packages.nixファイルに記述すること。
#			"mas"
#		];

#		casks = [
#			# GUIソフトウェア。
#			#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-homebrew.casks
#			"visual-studio-code"	# 開発環境
#			"docker-desktop"	# 仮想環境
#			"firefox"	# ブラウザ
#			"google-chrome"	# ブラウザ
#			"macvim-app"	# GUIのmac向けvimエディタ。
#			"goneovim"	# GUIのGo言語vimエディタ。
#		];
#	};

#これでは管理できない。	targets.darwin.defaults = {
#これでは管理できない。		dock = {
#これでは管理できない。			persistent-apps = [
#これでは管理できない。				"/System/Applications/Utilities/Terminal.app"
#これでは管理できない。				"/Applications/Safari.app"	# ブラウザ。
#これでは管理できない。				#"/System/Cryptexes/App/System/Applications/Safari.app"	←☆正式Path。
#これでは管理できない。				"/Applications/LibreWolf.app"	# ブラウザ。
#これでは管理できない。				"/Applications/Vivaldi.app"	# ブラウザ。
#これでは管理できない。				"/Applications/Mullvad Browser.app"	# ブラウザ。
#これでは管理できない。				"/Applications/DuckDuckGo.app"	# ブラウザ。
#これでは管理できない。				"/Applications/Firefox.app"	# ブラウザ。
#これでは管理できない。				"/Applications/Brave Browser.app"	# ブラウザ。
#これでは管理できない。				"/Applications/Slack.app"	# チャットアプリ。
#これでは管理できない。				"/Applications/Thunderbird.app"	# メールクライアントアプリ。
#これでは管理できない。				"/Applications/MacVim.app"	# エディタ。
#これでは管理できない。			];
#これでは管理できない。		};
#これでは管理できない。	};
	home.activation.configureDock =
		lib.hm.dag.entryAfter [ "writeBoundary" ] ''
#			dockutil --remove all

#			dockutil --add "/System/Applications/Utilities/Terminal.app"
#			dockutil --add "/Applications/Safari.app"
#			dockutil --add "/Applications/Vivaldi.app"	# ブラウザ。
#			dockutil --add "/Applications/Mullvad Browser.app"	# ブラウザ。
#			dockutil --add "/Applications/DuckDuckGo.app"	# ブラウザ。
#			dockutil --add "/Applications/Firefox.app"	# ブラウザ。
#			dockutil --add "/Applications/Brave Browser.app"	# ブラウザ。
#			dockutil --add "/Applications/Slack.app"	# チャットアプリ。
#			dockutil --add "/Applications/Thunderbird.app"	# メールクライアントアプリ。
#			dockutil --add "/Applications/MacVim.app"	# エディタ。
# ----------------------
#err			nix shell nixpkgs#dockutil -c dockutil --add "/System/Applications/Utilities/Terminal.app"
#err			nix shell nixpkgs#dockutil -c dockutil --add "/Applications/Safari.app"
#err			nix shell nixpkgs#dockutil -c dockutil --add "/Applications/Vivaldi.app"	# ブラウザ。
#err			nix shell nixpkgs#dockutil -c dockutil --add "/Applications/Mullvad Browser.app"	# ブラウザ。
#err			nix shell nixpkgs#dockutil -c dockutil --add "/Applications/DuckDuckGo.app"	# ブラウザ。
#err			nix shell nixpkgs#dockutil -c dockutil --add "/Applications/Firefox.app"	# ブラウザ。
#err			nix shell nixpkgs#dockutil -c dockutil --add "/Applications/Brave Browser.app"	# ブラウザ。
#err			nix shell nixpkgs#dockutil -c dockutil --add "/Applications/Slack.app"	# チャットアプリ。
#err			nix shell nixpkgs#dockutil -c dockutil --add "/Applications/Thunderbird.app"	# メールクライアントアプリ。
#err			nix shell nixpkgs#dockutil -c dockutil --add "/Applications/MacVim.app"	# エディタ。
# ----------------------
			${pkgs.dockutil}/bin/dockutil --remove all
			${pkgs.dockutil}/bin/dockutil --add "/System/Applications/Utilities/Terminal.app"
			${pkgs.dockutil}/bin/dockutil --add "/Applications/Safari.app"
#			${pkgs.dockutil}/bin/dockutil --add "/Applications/Vivaldi.app"	# ブラウザ。
#			${pkgs.dockutil}/bin/dockutil --add "/Applications/vivaldiMacARM"	# ブラウザ。
			${pkgs.dockutil}/bin/dockutil --add "/Applications/Nix Apps/Vivaldi.app"	# ブラウザ	←☆Dockに紐付けられない。
			${pkgs.dockutil}/bin/dockutil --add "/Applications/Mullvad Browser.app"	# ブラウザ。
			${pkgs.dockutil}/bin/dockutil --add "/Applications/DuckDuckGo.app"	# ブラウザ。
			${pkgs.dockutil}/bin/dockutil --add "/Applications/Firefox.app"	# ブラウザ。
			${pkgs.dockutil}/bin/dockutil --add "/Applications/Brave Browser.app"	# ブラウザ。
			${pkgs.dockutil}/bin/dockutil --add "/Applications/Slack.app"	# チャットアプリ。
			${pkgs.dockutil}/bin/dockutil --add "/Applications/Thunderbird.app"	# メールクライアントアプリ。
			${pkgs.dockutil}/bin/dockutil --add "/Applications/MacVim.app"	# エディタ。

#err			killall Dock || true
#err			${pkgs.dockutil}/bin/killall Dock || true
			/usr/bin/killall Dock || true
	'';

	# ディレクトリ作成。
	home.activation.createDirs =
		lib.hm.dag.entryAfter [ "writeBoundary" ] ''
			mkdir -p ~/Documents/Screenshots
			mkdir -p ~/.config/home-manager/
			mkdir -p ~/.config/git/
			mkdir -p ~/.config/shell/
#			mkdir -p ~/.config/ssh/
			mkdir -p ~/.vim_backup/undofile/
			mkdir -p ~/.vim_backup/sessions/
#作成済み			mkdir -p /Users/Shared/nix-common
		'';

	# nix-darwin でない一般ユーザーでも設定可能な項目
	home.activation.applySystemDefaults =
		lib.hm.dag.entryAfter [ "writeBoundary" ] ''
			echo "Applying macOS user defaults..."

			# --- Dock 設定 ---
			$DRY_RUN_CMD /usr/bin/defaults write com.apple.dock wvous-bl-corner -int 13
			$DRY_RUN_CMD /usr/bin/defaults write com.apple.dock wvous-br-corner -int 1
			$DRY_RUN_CMD /usr/bin/defaults write com.apple.dock wvous-tl-corner -int 1
			$DRY_RUN_CMD /usr/bin/defaults write com.apple.dock wvous-tr-corner -int 1
			$DRY_RUN_CMD /usr/bin/defaults write com.apple.dock tilesize -int 57
			$DRY_RUN_CMD /usr/bin/defaults write com.apple.dock show-recents -bool false
			$DRY_RUN_CMD /usr/bin/defaults write com.apple.dock mru-spaces -bool false
			$DRY_RUN_CMD killall Dock 2>/dev/null || true

			# --- Finder 設定 ---
			$DRY_RUN_CMD /usr/bin/defaults write -g AppleShowAllExtensions -bool true
			$DRY_RUN_CMD /usr/bin/defaults write com.apple.finder AppleShowAllFiles -bool true
			$DRY_RUN_CMD /usr/bin/defaults write com.apple.finder ShowPathbar -bool true
			$DRY_RUN_CMD /usr/bin/defaults write com.apple.finder ShowStatusBar -bool true
			$DRY_RUN_CMD /usr/bin/defaults write com.apple.finder NewWindowTarget -string "PfDe"
			$DRY_RUN_CMD /usr/bin/defaults write com.apple.finder ShowMountedServersOnDesktop -bool true
			$DRY_RUN_CMD /usr/bin/defaults write com.apple.finder FXEnableExtensionChangeWarning -bool false
			$DRY_RUN_CMD /usr/bin/defaults write com.apple.finder FXPreferredViewStyle -string "Nlsv"
			$DRY_RUN_CMD /usr/bin/defaults write com.apple.finder FXDefaultSearchScope -string "SCcf"
			$DRY_RUN_CMD killall Finder 2>/dev/null || true

			# --- メニューバー設定 ---
			$DRY_RUN_CMD /usr/bin/defaults write com.apple.controlcenter BatteryShowPercentage -bool true
			$DRY_RUN_CMD /usr/bin/defaults write com.apple.controlcenter Bluetooth -bool true
			$DRY_RUN_CMD /usr/bin/defaults write NSGlobalDomain menuExtraClock_Show24Hour -bool true
			$DRY_RUN_CMD /usr/bin/defaults write NSGlobalDomain menuExtraClock_ShowDayOfMonth -bool true
			$DRY_RUN_CMD /usr/bin/defaults write NSGlobalDomain menuExtraClock_ShowDayOfWeek -bool true

			# メニューバー
			$DRY_RUN_CMD /usr/bin/defaults write com.apple.menuextra.clock Show24Hour -bool true
			$DRY_RUN_CMD /usr/bin/defaults write com.apple.menuextra.clock ShowDayOfMonth -bool true
			$DRY_RUN_CMD /usr/bin/defaults write com.apple.menuextra.clock ShowDayOfWeek -bool true
			$DRY_RUN_CMD /usr/bin/defaults write com.apple.menuextra.clock IsAnalog -bool false
			$DRY_RUN_CMD /usr/bin/defaults write com.apple.controlcenter BatteryShowPercentage -bool true
			$DRY_RUN_CMD /usr/bin/defaults write com.apple.controlcenter Bluetooth -bool true

			# --- キーボード設定 ---
			$DRY_RUN_CMD /usr/bin/defaults write NSGlobalDomain NSAutomaticCapitalizationEnabled -bool false
			$DRY_RUN_CMD /usr/bin/defaults write NSGlobalDomain NSAutomaticSpellingCorrectionEnabled -bool false
			$DRY_RUN_CMD /usr/bin/defaults write NSGlobalDomain KeyRepeat -int 7
#			$DRY_RUN_CMD /usr/bin/defaults write -g NSAutomaticCapitalizationEnabled -bool false
#			$DRY_RUN_CMD /usr/bin/defaults write -g NSAutomaticSpellingCorrectionEnabled -bool false
#			$DRY_RUN_CMD /usr/bin/defaults write -g NSAutomaticDashSubstitutionEnabled -bool false
#			$DRY_RUN_CMD /usr/bin/defaults write -g NSAutomaticInlinePredictionEnabled -bool false
#			$DRY_RUN_CMD /usr/bin/defaults write -g NSAutomaticPeriodSubstitutionEnabled -bool false
#			$DRY_RUN_CMD /usr/bin/defaults write -g NSAutomaticQuoteSubstitutionEnabled -bool false
#			$DRY_RUN_CMD /usr/bin/defaults write -g KeyRepeat -int 7
#			$DRY_RUN_CMD /usr/bin/defaults write -g ApplePressAndHoldEnabled -bool false
#			$DRY_RUN_CMD /usr/bin/defaults write -g AppleKeyboardUIMode -int 2
			$DRY_RUN_CMD /usr/bin/defaults write NSGlobalDomain NSAutomaticDashSubstitutionEnabled -bool false
			$DRY_RUN_CMD /usr/bin/defaults write NSGlobalDomain NSAutomaticInlinePredictionEnabled -bool false
			$DRY_RUN_CMD /usr/bin/defaults write NSGlobalDomain NSAutomaticPeriodSubstitutionEnabled -bool false
			$DRY_RUN_CMD /usr/bin/defaults write NSGlobalDomain NSAutomaticQuoteSubstitutionEnabled -bool false
			$DRY_RUN_CMD /usr/bin/defaults write NSGlobalDomain ApplePressAndHoldEnabled -bool false
			$DRY_RUN_CMD /usr/bin/defaults write NSGlobalDomain AppleKeyboardUIMode -int 2

			# --- マウス/トラックパッド設定 ---
			$DRY_RUN_CMD /usr/bin/defaults write .GlobalPreferences com.apple.mouse.scaling -float 2.5
			$DRY_RUN_CMD /usr/bin/defaults write NSGlobalDomain com.apple.trackpad.scaling -float 1.5
			$DRY_RUN_CMD /usr/bin/defaults write NSGlobalDomain TrackpadRightClick -bool true
#			$DRY_RUN_CMD /usr/bin/defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad TrackpadRightClick -bool true
			$DRY_RUN_CMD /usr/bin/defaults write NSGlobalDomain com.apple.swipescrolldirection -bool true
			$DRY_RUN_CMD /usr/bin/defaults write NSGlobalDomain TrackpadRotate -bool true
#			$DRY_RUN_CMD /usr/bin/defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad TrackpadRotate -bool true

			# --- スクリーンショット設定 ---
#			$DRY_RUN_CMD mkdir -p "$HOME/Documents/screenshots"
			$DRY_RUN_CMD /usr/bin/defaults write com.apple.screencapture location -string "$HOME/Documents/screenshots"
			$DRY_RUN_CMD /usr/bin/defaults write com.apple.screencapture type -string "png"
			$DRY_RUN_CMD /usr/bin/defaults write com.apple.screencapture disable-shadow -bool true
			$DRY_RUN_CMD killall SystemUIServer 2>/dev/null || true

			# --- セキュリティ設定(ユーザーレベル) ---
			$DRY_RUN_CMD /usr/bin/defaults write com.apple.AppStore useTouchIDForPurchases -bool false

			# 一般
			$DRY_RUN_CMD /usr/bin/defaults write -g AppleShowScrollBars -string "Always"
			$DRY_RUN_CMD /usr/bin/defaults write -g NSNavPanelExpandedStateForSaveMode2 -bool true
			$DRY_RUN_CMD /usr/bin/defaults write -g AppleTemperatureUnit -string "Celsius"
			$DRY_RUN_CMD /usr/bin/defaults write -g AppleMeasurementUnits -string "Centimeters"
			$DRY_RUN_CMD /usr/bin/defaults write -g NSDocumentSaveNewDocumentsToCloud -bool false

			# アプリのデフォルト起動確認(duti)
			if [ -d "/Applications/MacVim.app" ]; then
#				${pkgs.duti}/bin/duti -s com.goneovim.goneovim public.xxx all
				${pkgs.duti}/bin/duti -s org.vim.MacVim public.plain-text all
				${pkgs.duti}/bin/duti -s org.vim.MacVim public.source-code all
				${pkgs.duti}/bin/duti -s org.vim.MacVim public.shell-script all
				${pkgs.duti}/bin/duti -s org.vim.MacVim public.json all
				${pkgs.duti}/bin/duti -s org.vim.MacVim public.yaml all
				${pkgs.duti}/bin/duti -s org.vim.MacVim public.xml all
				${pkgs.duti}/bin/duti -s org.vim.MacVim net.daringfireball.markdown all
			fi

			echo "Done applying user /usr/bin/defaults."
	'';
}
