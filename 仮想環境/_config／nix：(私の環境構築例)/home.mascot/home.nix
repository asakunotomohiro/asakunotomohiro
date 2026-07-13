#{ pkgs, ... }:
{ config, lib, pkgs, ... }:


# ユーザ個別手動作業。
#	mkdir -p ~/.config/nix-manager
#	nix run home-manager -- switch --flake .#mascot

{
	# home-manager標準設定。
	home.username = "mascot";	#	←☆名前設定。
	home.homeDirectory = "/Users/mascot";	#	←☆名前設定。
	home.stateVersion = "25.11";

	programs.home-manager.enable = true;
#	imports = [
#		./git.nix
#		./zsh.nix
#		./macvim.nix
#		./nvim.nix
#		./tmux.nix
#	];
#	imports = [
#		/Users/Shared/nix-common/common-packages.nix	# 管理者権限が作成した共通ファイル。
#	];

#	# mascotユーザだけが使う追加パッケージ
#	home.packages = with pkgs; [
#		go
#	];

	# ディレクトリ作成。
	home.activation.createDirs =
		lib.hm.dag.entryAfter [ "writeBoundary" ] ''
			mkdir -p ~/Documents/Screenshots
#作成済み			mkdir -p /Users/Shared/nix-common
		'';
# --- スクリーンショット保存用ディレクトリ作成 ---
	home.activation.createScreenshotDir =
		lib.hm.dag.entryAfter [ "writeBoundary" ] ''
			echo "Creating screenshot directory..."
			$DRY_RUN_CMD mkdir -p "$HOME/Documents/Screenshots"
			# 既に存在するか確認してメッセージ表示
			if [ -d "$HOME/Documents/screenshots" ]; then
				echo "Screenshots directory created: $HOME/Documents/Screenshots"
			else
				echo "Failed to create screenshots directory"
			fi
	'';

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

	programs.zsh.enable = true;
	programs.tmux.enable = true;	#	←☆tmuxコマンドで使えるようになる。
	programs.git.enable = true;

	# シェルエイリアス（管理者と同じものをコピー）
	programs.zsh.shellAliases = {
		h = "history -i -25 ";
		ll = "ls -hGFlt ";
		tarview = "tar tvf ";
		tarball = "tar -czvf ";
		unball = "tar -xzvf ";
		gitll = "git log -25 --graph --oneline --first-parent ";
		tree = "tree -N ";
		visudo = "sudo visudo ";
		df = "df -Hi ";
		grep = "grep --color=always -EHin ";
		dirs = "dirs -l -v ";
	};

	# パッケージ(管理者と共通)
	home.packages = with pkgs; [
		duti
		go
		perl
		wget
		git
	];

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
			$DRY_RUN_CMD killall Dock 2>/dev/null || true

			# --- Finder 設定 ---
			$DRY_RUN_CMD /usr/bin/defaults write -g AppleShowAllExtensions -bool true
			$DRY_RUN_CMD /usr/bin/defaults write com.apple.finder AppleShowAllFiles -bool true
			$DRY_RUN_CMD /usr/bin/defaults write com.apple.finder ShowPathbar -bool true
			$DRY_RUN_CMD /usr/bin/defaults write com.apple.finder ShowStatusBar -bool true
			$DRY_RUN_CMD /usr/bin/defaults write com.apple.finder NewWindowTarget -string "PfDe"
			$DRY_RUN_CMD /usr/bin/defaults write com.apple.finder ShowMountedServersOnDesktop -bool true

			# --- メニューバー設定 ---
			$DRY_RUN_CMD /usr/bin/defaults write com.apple.controlcenter BatteryShowPercentage -bool true
			$DRY_RUN_CMD /usr/bin/defaults write com.apple.controlcenter Bluetooth -bool true
			$DRY_RUN_CMD /usr/bin/defaults write NSGlobalDomain menuExtraClock_Show24Hour -bool true
			$DRY_RUN_CMD /usr/bin/defaults write NSGlobalDomain menuExtraClock_ShowDayOfMonth -bool true
			$DRY_RUN_CMD /usr/bin/defaults write NSGlobalDomain menuExtraClock_ShowDayOfWeek -bool true

			# --- キーボード設定 ---
			$DRY_RUN_CMD /usr/bin/defaults write NSGlobalDomain NSAutomaticCapitalizationEnabled -bool false
			$DRY_RUN_CMD /usr/bin/defaults write NSGlobalDomain NSAutomaticSpellingCorrectionEnabled -bool false
			$DRY_RUN_CMD /usr/bin/defaults write NSGlobalDomain KeyRepeat -int 7

			# --- マウス/トラックパッド設定 ---
			$DRY_RUN_CMD /usr/bin/defaults write .GlobalPreferences com.apple.mouse.scaling -float 2.5
			$DRY_RUN_CMD /usr/bin/defaults write NSGlobalDomain com.apple.trackpad.scaling -float 1.5
			$DRY_RUN_CMD /usr/bin/defaults write NSGlobalDomain TrackpadRightClick -bool true
			$DRY_RUN_CMD /usr/bin/defaults write NSGlobalDomain com.apple.swipescrolldirection -bool true
			$DRY_RUN_CMD /usr/bin/defaults write NSGlobalDomain TrackpadRotate -bool true

			# --- スクリーンショット設定 ---
			$DRY_RUN_CMD /usr/bin/defaults write com.apple.screencapture location -string "$HOME/Documents/screenshots"
			$DRY_RUN_CMD /usr/bin/defaults write com.apple.screencapture type -string "png"
			$DRY_RUN_CMD /usr/bin/defaults write com.apple.screencapture disable-shadow -bool true

			# --- セキュリティ設定(ユーザーレベル) ---
			$DRY_RUN_CMD /usr/bin/defaults write com.apple.AppStore useTouchIDForPurchases -bool false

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
