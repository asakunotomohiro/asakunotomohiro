{ config, lib, pkgs, ... }:

# ユーザ個別手動作業。
#	mkdir -p ~/.config/home-manager;
#	date; nix run home-manager -- switch --flake .#Guest; echo $?; date;
#	date; nix run home-manager -- switch --flake ~/.config/home-manager#Guest; echo $?; date;

{
	# home-manager標準設定。
	home.username = "Guest";
	home.homeDirectory = "/Users/Guest";
	home.stateVersion = "25.11";

	programs.home-manager.enable = true;
#	programs.zsh.enable = true;
	programs.zsh = {
#		enable = true;

		profileExtra = ''
			. "/nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh"
		'';
	};
#	programs.tmux.enable = true;	#	←☆tmuxコマンドで使えるようになる。
	programs.git.enable = true;

	imports = [
#		./git.nix
#		./zsh.nix
#		./macvim.nix
#		./nvim.nix
#		./tmux.nix
#		/Users/Shared/nix-common/common-packages.nix	#	←☆管理者権限が作成した共通ファイルだが、外部ファイル扱いなので、読み込めない(err扱い)。
		./safari.nix
		./terminal.nix
	];


#	# Guestユーザだけが使う追加パッケージ
#	home.packages = with pkgs; [
#		duti
#		go
#	];
#	{
#		nixpkgs.config.allowUnfreePredicate =
#			pkg:
#				builtins.elem
#					(pkgs.lib.getName pkg)
#					[
#						# プログラミング言語。
#						"rustc"
#						"cargo"
#
#						# 開発環境。
#						"arduino-ide"
#						"android-studio"
#						"claude"
#						"eclipse-ide"
#						"netbeans"
#						"visual-studio-code"
#
#						# 仮想環境。
#						"vagrant-vmware-utility"
#						"virtualbox"
#
#						# ツール。
#						"cryptomator"
#						"evernote"
#						"youtube-to-mp3"
#
#						# オフィス。
#						"libreoffice"
#
#						# エディタ。
#						"coteditor"
#						"neovide-app"
#						"obsidian"
#
#						# 通信系。
#						"twingate"
#						"surfshark"
#						"nordvpn"
#						"aviatrix-vpn-client"
#						"adguard-vpn"
#						"cyberghost-vpn"
#						"expressvpn"
#						"private-internet-access"
#						"privadovpn"
#						"proton-mail-bridge"
#						"proton-meet"
#						"windows-app"
#					];
#	}
#	nixpkgs = {
#		config = {
#			permittedInsecurePackages = [
#				"electron-39.8.10"	#	←☆古いバージョンを許容するためのバージョン指定設定。
#			];
#		};
#	};
	# パッケージ(当ユーザ特有)。
	home.packages = with pkgs; [
		# GUIソフトウェアは、ここではインストールできない(手動で入手し、手動でインストールする必要がある)。
#		rustc
#		cargo

#		arduino-ide
#		android-studio
#		claude		# nix eval nixpkgs#claude.meta.license
#		eclipse-ide	# nix eval nixpkgs#eclipse-ide.meta.license
#		netbeans

#		vagrant-vmware-utility	# nix eval nixpkgs#vagrant-vmware-utility.meta.license
#		virtualbox

#		evernote	# nix eval nixpkgs#evernote.meta.license

#		coteditor	# nix eval nixpkgs#coteditor.meta.license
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
#		proton-mail-bridge
#		proton-meet
#		windows-app
#		youtube-to-mp3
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
#			"vivaldi"	# ブラウザ
#			"visual-studio-code"	# 開発環境
#			"docker-desktop"	# 仮想環境
#			"firefox"	# ブラウザ
#			"google-chrome"	# ブラウザ
#			"macvim-app"	# GUIのmac向けvimエディタ。
#			"goneovim"	# GUIのGo言語vimエディタ。
#		];
#	};

	home.activation.configureDock =
		lib.hm.dag.entryAfter [ "writeBoundary" ] ''
			${pkgs.dockutil}/bin/dockutil --remove all
			${pkgs.dockutil}/bin/dockutil --add "/System/Applications/Utilities/Terminal.app"
			${pkgs.dockutil}/bin/dockutil --add "/Applications/Safari.app"
			${pkgs.dockutil}/bin/dockutil --add "/Applications/Brave Browser.app"	# ブラウザ。
			${pkgs.dockutil}/bin/dockutil --add "/Applications/Vivaldi.app"			# ブラウザ。
			${pkgs.dockutil}/bin/dockutil --add "/Applications/Mullvad Browser.app"	# ブラウザ。
			${pkgs.dockutil}/bin/dockutil --add "/Applications/DuckDuckGo.app"		# ブラウザ。
			${pkgs.dockutil}/bin/dockutil --add "/Applications/Firefox.app"			# ブラウザ。
			${pkgs.dockutil}/bin/dockutil --add "/Applications/MacVim.app"			# エディタ。

			/usr/bin/killall Dock || true
	'';

	# ディレクトリ作成。
	home.activation.createDirs =
		lib.hm.dag.entryAfter [ "writeBoundary" ] ''
			mkdir -p ~/Documents/Screenshots

#			mkdir -p ~/.config/home-manager/	←☆シェルで作成済み。
#			mkdir -p ~/.config/nix-darwin/
			mkdir -p ~/.config/git/
			mkdir -p ~/.config/shell/
#			mkdir -p ~/.config/ssh/
#			mkdir -p ~/.config/neovide/
#			mkdir -p ~/.config/nvim/

			mkdir -p ~/.vim/pack/minpac/opt
			mkdir -p ~/.vim/after/ftplugin
			mkdir -p ~/.vim/colors
			mkdir -p ~/.vim/compiler
			mkdir -p ~/.vim/doc
			mkdir -p ~/.vim/ftdetect
			mkdir -p ~/.vim/ftplugin
			mkdir -p ~/.vim/indent
			mkdir -p ~/.vim/keymap
			mkdir -p ~/.vim/plugin
			mkdir -p ~/.vim/syntax

			mkdir -p ~/.vim_backup/undofile/
			mkdir -p ~/.vim_backup/sessions/

#作成済み			mkdir -p /Users/Shared/nix-common
		'';

#	home.file.".zprofile".source = ./presentConfig/_zprofile;	目的と異なる結果になった。
#上記"programs.zsh.enable = true;"があるため、ここではエラーになる。	home.file.".zprofile".source =
#上記"programs.zsh.enable = true;"があるため、ここではエラーになる。		config.lib.file.mkOutOfStoreSymlink
#上記"programs.zsh.enable = true;"があるため、ここではエラーになる。			"${config.home.homeDirectory}/.config/home-manager/presentConfig/_zprofile";
			# ※このリンク作成では、"home-manager generations"のrollbackでは戻らない。
#		読み込み順位。
#			1. .zshenv
#			      ↓
#			2. .zprofile
#			      ↓
#			3. .zshrc
#			      ↓
#			4. .zlogin
#	home.file.".zshrc".source = ./presentConfig/_zshrc;	目的と異なる結果になった。
#上記"programs.zsh.enable = true;"があるため、ここではエラーになる。	home.file.".zshrc".source =
#上記"programs.zsh.enable = true;"があるため、ここではエラーになる。		config.lib.file.mkOutOfStoreSymlink
#上記"programs.zsh.enable = true;"があるため、ここではエラーになる。			"${config.home.homeDirectory}/.config/home-manager/presentConfig/_zshrc";
#			 ※このリンク作成では、"home-manager generations"のrollbackでは戻らない。

	home.file.".zprofile".source =
		config.lib.file.mkOutOfStoreSymlink
			"${config.home.homeDirectory}/.config/home-manager/presentConfig/_zprofile";
#			./presentConfig/_zprofile;

	home.file.".zshrc".source =
		config.lib.file.mkOutOfStoreSymlink
			"${config.home.homeDirectory}/.config/home-manager/presentConfig/_zshrc";
#			./presentConfig/_zshrc;

	home.file.".config/nvim".source =
		config.lib.file.mkOutOfStoreSymlink
			"${config.home.homeDirectory}/.config/home-manager/presentConfig/nvimDir";
#			./presentConfig/nvimDir;

	home.file.".vimrc".source =
		config.lib.file.mkOutOfStoreSymlink
			"${config.home.homeDirectory}/.config/home-manager/presentConfig/_vimrc";
#			./presentConfig/_vimrc;

	home.file.".gvimrc".source =
		config.lib.file.mkOutOfStoreSymlink
			"${config.home.homeDirectory}/.config/home-manager/presentConfig/_gvimrc";
#			./presentConfig/_gvimrc;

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
				${pkgs.duti}/bin/duti -s com.neovide.neovide public.plain-text all
				${pkgs.duti}/bin/duti -s com.neovide.neovide public.source-code all
				${pkgs.duti}/bin/duti -s com.neovide.neovide public.shell-script all
				${pkgs.duti}/bin/duti -s com.neovide.neovide public.json all
				${pkgs.duti}/bin/duti -s com.neovide.neovide public.yaml all
				${pkgs.duti}/bin/duti -s com.neovide.neovide public.xml all
				${pkgs.duti}/bin/duti -s com.neovide.neovide net.daringfireball.markdown all
			fi

			echo "Done applying user /usr/bin/defaults."
	'';
}
