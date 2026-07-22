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

	imports = [
#		./git.nix
#		./zsh.nix
#		./macvim.nix
#		./nvim.nix
#		./tmux.nix
#		/Users/Shared/nix-common/common-packages.nix	#	←☆管理者権限が作成した共通ファイルだが、外部ファイル扱いなので、読み込めない(err扱い)。
		./safari.nix
		./terminal.nix
		./package-vivaldi.nix
	];





#	{
#		allowUnfreePredicate = pkg:
#		builtins.elem (pkg.pname or "") [
##		builtins.elem (pkg.pname) [
#			"vivaldi"
#		];
#	};
#	{
		# 以下、意味がない。
		#nixpkgs.config.allowUnfreePredicate = pkg:
		## nix eval nixpkgs#vivaldi.meta.license　←`fullName = "Unfree"`の結果の場合、以下に記述する必要がある。
		##	※独自ライセンスの場合が該当する。
		#builtins.elem (pkg.pname or "") [
		#	"vivaldi"
		#];
	#	nixpkgs.config.allowUnfree = true;
#	}

#	# mascotユーザだけが使う追加パッケージ
#	home.packages = with pkgs; [
#		duti
#		go
#	];
	nixpkgs = {
		config = {
			permittedInsecurePackages = [
				"electron-39.8.10"	#	←☆古いバージョンを許容するためのバージョン指定設定。
			];
		};
	};
	# パッケージ(管理者と共通)
	home.packages = with pkgs; [
#		rust
		rustc
		cargo
#		dockutil
#err		vivaldi
#		vivaldiMacARM

#err		vivaldi
#err		tor-browser
#err		tor-browser-15.0.17
#インストール済み。		firefox
#err		duckduckgo	# nix eval nixpkgs#duckduckgo.meta.license
#err		chromium
#err		chromium-149.0.7827.200
#err		brave-browser	# nix eval nixpkgs#brave-browser.meta.license
#err		mullvad-browser
#err		mullvad-browser-15.0.16

#err		arduino-ide
#err		arduino-ide-2.3.6
#err		android-studio
#err		android-studio-stable-2025.2.1.8
#err		claude		# nix eval nixpkgs#claude.meta.license
#err		eclipse-ide	# nix eval nixpkgs#eclipse-ide.meta.license
		netbeans

#インストール済み。		docker-desktop
#err		vagrant-vmware-utility	# nix eval nixpkgs#vagrant-vmware-utility.meta.license
#err		virtualbox
#err		virtualbox-7.2.4
		
#err		bitwarden
		bitwarden-desktop
#err		box-drive	# nix eval nixpkgs#box-drive.meta.license
#err		cryptomator
#err		cryptomator-1.19.2
#err		evernote	# nix eval nixpkgs#evernote.meta.license
#err		gpg-suite	# nix eval nixpkgs#gpg-suite.meta.license
#err		izip		# nix eval nixpkgs#izip.meta.license
#err		atok		# nix eval nixpkgs#atok.meta.license
		
#err		libreoffice
#err		libreoffice-25.2.6.2-wrapped
		
#err		coteditor	# nix eval nixpkgs#coteditor.meta.license
#err		neovide-app	# nix eval nixpkgs#neovide-app.meta.license
#インストール済み。		macvim-app
#err		standard-notes
#err		obsidian
#err		obsidian-1.10.3
		
#err		surfshark
#err		nordvpn
#err		aviatrix-vpn-client
#err		adguard-vpn
#err		cyberghost-vpn
#err		expressvpn
#err		expressvpn-3.52.0.2
#err		private-internet-access
#err		privadovpn
		keybase
#err		openvpn-connect
#err		proton-mail-bridge
#err		proton-meet
#err		protonvpn
#err		tuta-mail
#err		slack
#err		slack-4.48.100
		thunderbird
#err		windows-app
#err		youtube-to-mp3
		
#err		minecraft
		prismlauncher
		
#err		omnifocus
#err		omnigraffle
#err		omniplan
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
	];


#err	homebrew = {
#err		enable = true;
#err	
#err		casks = [
#err			"vivaldi"
#err		];
#err	};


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
# --- スクリーンショット保存用ディレクトリ作成 ---
#	home.activation.createScreenshotDir =
#		lib.hm.dag.entryAfter [ "writeBoundary" ] ''
#			echo "Creating screenshot directory..."
#			$DRY_RUN_CMD mkdir -p "$HOME/Documents/Screenshots"
#			# 既に存在するか確認してメッセージ表示
#			if [ -d "$HOME/Documents/screenshots" ]; then
#				echo "Screenshots directory created: $HOME/Documents/Screenshots"
#			else
#				echo "Failed to create screenshots directory"
#			fi
#	'';

#	# --- スクリーンショット保存先設定 ---
#	home.activation.setScreenshotSavePath =
#		lib.hm.dag.entryAfter [ "createScreenshotDir" ] ''
#			echo "Setting screenshot save location..."
#			$DRY_RUN_CMD defaults write com.apple.screencapture location -string "$HOME/Documents/Screenshots"
#			$DRY_RUN_CMD defaults write com.apple.screencapture type -string "png"
#			$DRY_RUN_CMD defaults write com.apple.screencapture disable-shadow -bool true
#
#			# 反映確認
#			CURRENT_PATH=$(defaults read com.apple.screencapture location 2>/dev/null)
#			if [ "$CURRENT_PATH" = "$HOME/Documents/Screenshots" ]; then
#				echo "Screenshot save location set to: $CURRENT_PATH"
#			else
#				echo "Screenshot location may not be correctly set: $CURRENT_PATH"
#			fi
#	'';
#
#	# --- 参考：他の一般的な設定 ---
#	home.activation.applySystemDefaults =
#		lib.hm.dag.entryAfter [ "setScreenshotSavePath" ] ''
#			# Dock 設定、Finder 設定などは以前の回答を参照
#			echo "All user defaults applied."
#	'';

	# シェルエイリアス(管理者と同じものをコピー)
#	programs.zsh = {
#		initExtraFirst = ''
#			bindkey -v
#		'';
##err		shellInit = "bindkey -v";  # 念押し
##		viMode.enable = true;  # これだけで OK
##		viMode = {
##err			enable = true;
##
##			# 各種モードのマッピング(必要に応じてカスタマイズ)
###			modeIndicators = {
###				insert = "(INS) ";
###				visual = "(VIS) ";
###				replace = "(REP) ";
###			};
##		};
#		shellAliases = {
#			h = "history -i -25 ";
#			ll = "ls -hGFlt ";
#			tarview = "tar tvf ";
#			tarball = "tar -czvf ";
#			unball = "tar -xzvf ";
#			gitll = "git log -25 --graph --oneline --first-parent ";
#			tree = "tree -N ";
#			visudo = "sudo visudo ";
#			df = "df -Hi ";
#			grep = "grep --color=always -EHin ";
#			dirs = "dirs -l -v ";
#		};
#	};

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

#	imports = [
#		./git.nix
#		./zsh.nix
#		./macvim.nix
#		./nvim.nix
#		./tmux.nix
##		/Users/Shared/nix-common/common-packages.nix
#	];
}
