{ pkgs, inputs, self, ... }:

{
	# === Nix基本設定 ===
	nix.enable = false;
	nix.settings.experimental-features = [
		"nix-command"
		"flakes"
	];
	# 利用するシェルを指定する。
	# programs.fish.enable = true;
#	programs.zsh.enable = true;
	programs.zsh = {
		enable = true;
		enableCompletion = true;
	};

	system.stateVersion = 6;
	nixpkgs.hostPlatform = "aarch64-darwin";



	environment.shellAliases = {
		#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-environment.shellAliases
		ll = "ls -Flt";
	};

	#environment.systemPackages = [
	#	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-environment.systemPackages
	#	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-programs.gnupg.package
	#	pkgs.firefox
	#	pkgs.thunderbird
	#];


	# 起動チャイムを無効。
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.startup.chime
	system.startup.chime = false;

	# アプリケーションファイアウォールを有効。
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-networking.applicationFirewall.enable
	networking.applicationFirewall.enable = true;

	# ステルスモードを有効。
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-networking.applicationFirewall.enableStealthMode
	networking.applicationFirewall.enableStealthMode = true;

	# === DNS ===
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-networking.localHostName:~:text=networking.computerName
	networking.computerName = "asakunotomohiroMacBook-Pro";	# ここに記述するのは正しいのか？
	networking.hostName = "MacBookPro2026";	# ここに記述するのは正しいのか？
	networking.localHostName = "asakunotomohiroLocalMacBook-Pro";	# ここに記述するのは正しいのか？

	# 時刻と日付を表示するときに使用するタイムゾーン。
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-time.timeZone
	#	https://en.wikipedia.org/wiki/List_of_tz_database_time_zones
	time.timeZone = "Asia/Tokyo";


	# 電源管理設定(PMSet)	←☆上記が駄目だった場合、こっちを使う。
	#	https://ss64.com/mac/pmset.html
#	system.activationScripts.powerSettings.text = ''
#		# バッテリー駆動時: ディスプレイオフまで18分
#		sudo pmset -b displaysleep 18
#		# 電源アダプタ接続時: ディスプレイオフまで56分
#		sudo pmset -c displaysleep 56
#	'';
	system.activationScripts.powerSettings.text = ''
#		/usr/bin/pmset -b displaysleep 18	# バッテリ駆動時。
		/usr/bin/pmset -b displaysleep 20	# バッテリ駆動時。	←☆どれも有効化にできない。
#		/usr/bin/pmset -c displaysleep 56	# 電源接続時。
		/usr/bin/pmset -c displaysleep 60	# 電源接続時。	←☆どれも有効化にできない。
	'';
#err	activationScripts.powerSettings.text = ''
#err		/usr/bin/pmset -b displaysleep 18
#err		/usr/bin/pmset -c displaysleep 56
#err	'';
#	stdio = {
#		# Run after /dev has been mounted
#		deps = [ "specialfs" ];
#		text =
#			''
#			# Needed by some programs.
#			ln -sfn /proc/self/fd /dev/fd
#			ln -sfn /proc/self/fd/0 /dev/stdin
#			ln -sfn /proc/self/fd/1 /dev/stdout
#			ln -sfn /proc/self/fd/2 /dev/stderr
#			'';
#	};

	# ハードディスクがスリープするまでのアイドル時間(分単位)。
#err	power.sleep.harddisk = 480;
	power.sleep.harddisk = 480;


	# --- 【Game Center設定】 ---
	# Game Centerを無効化
	system.activationScripts.gameCenter.text = ''
	  launchctl unload -w /System/Library/LaunchAgents/com.apple.gamed.plist 2>/dev/null || true
	'';


	# 下記のCapsLockをControlに差し替えるための準備。
	system.keyboard.enableKeyMapping = true;

	# Caps Lock キーを Control に再マップ
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.keyboard.remapCapsLockToControl
#err	system.keyboard.remapCapsLockToControl = true;
	system.keyboard.remapCapsLockToControl = true;


	# カーソルのサイズを設定(デフォルト1)。
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.universalaccess.mouseDriverCursorSize
#err	system.defaults.universalaccess.mouseDriverCursorSize = 3;
#err	universalaccess.mouseDriverCursorSize = 3;
#err	system.activationScripts.cursorSize.text = ''
#err		defaults write com.apple.universalaccess mouseDriverCursorSize -int 3
#err	'';
	# アクセシビリティは、rootから変更できない設定(個人ユーザで個別設定を行うこと)。
#	system.activationScripts.cursorSize.text = ''
#		defaults write com.apple.universalaccess mouseDriverCursorSize -int 3
#	'';



	# トラックパッドのタップ動作を設定(デフォルト：タップしてクリック)。
#err	system.defaults.NSGlobalDomain."com.apple.mouse.tapBehavior" = false;
#err	NSGlobalDomain."com.apple.mouse.tapBehavior" = false;
#err	system.activationScripts.tapBehavior.text = ''
#err		defaults write NSGlobalDomain com.apple.mouse.tapBehavior -int 0
#err	'';
	system.activationScripts.tapBehavior.text = ''
		defaults write NSGlobalDomain com.apple.mouse.tapBehavior -int 0
	'';



	# --- === tmux設定 === ---
	# tmuxを設定。
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-programs.tmux.enable
	programs.tmux.enable = true;

	# コピーモードとtmuxペインのナビゲーションにvimタイルのキーバインドを有効。
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-programs.tmux.enableVim
	programs.tmux.enableVim = true;



	# --- === vim設定 === ---
	# vimを設定。
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-programs.vim.enable
	programs.vim.enable = true;

	# vim の適切な構成オプションを有効
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-programs.vim.enableSensible
	#programs.vim.enableSensible = true;

	# vim_configurable に使用する VAM プラグイン辞書。
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-programs.vim.plugins
	#programs.vim.plugins = true;

	# vim_configurable に使用する追加の vimrcConfig。
	#programs.vim.vimConfig = "";





	# --- === zsh設定 === ---
	# 履歴サイズを変更(デフォルト：2000)。
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-programs.zsh.histSize
	programs.zsh.histSize = 30000;




system.defaults = {

	# スクリーンキャプチャの保存先
#	system.defaults.screencapture.location = "~/Documents/Screenshots";
	screencapture.location = "~/Documents/Screenshots";

	# スクリーンキャプチャの形式
#	system.defaults.screencapture.type = "png";
	screencapture.type = "png";
	# 利用可能な値: png, jpg, gif, tiff, pdf

	# スクリーンショットに影を付けない
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.screencapture.disable-shadow
#	system.defaults.screencapture.disable-shadow = true;
	screencapture.disable-shadow = true;

	# --- 【Wi-Fi設定】 ---

	# --- 【Bluetooth設定】 ---

	# --- 【ネットワーク設定】 ---

	# MacOSのソフトウェアアップデートを自動的にインストールしない(デフォルト：false)。
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.SoftwareUpdate.AutomaticallyInstallMacOSUpdates
#err	system.defaults.softwareupdate.AutomaticallyInstallMacOSUpdates = false;
#	system.defaults.SoftwareUpdate.AutomaticallyInstallMacOSUpdates = false;
	SoftwareUpdate.AutomaticallyInstallMacOSUpdates = false;



	# --- 【Dock設定】 ---
	# ドック内のアイコンのサイズ(デフォルト：64)。
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.dock.tilesize
#	system.defaults.dock.tilesize = 74;
#	dock.tilesize = 74;	デカすぎだった。
	dock.tilesize = 57;

	#	https://daiderd.com/nix-darwin/manual/index.html#opt-system.defaults.dock.persistent-apps
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.dock.persistent-apps
	# 以下、インストールされていなくても枠を用意するようで、とりあえず設定する(当然クリックしても何も起動しない)。
#	system.defaults.dock.persistent-apps = [
	dock.persistent-apps = [
		"/System/Applications/Finder.app"
		"/System/Applications/Utilities/Terminal.app"
		"/Applications/Safari.app"	# ブラウザ。
		#"/System/Cryptexes/App/System/Applications/Safari.app"
		"/Applications/LibreWolf.app"	# ブラウザ。
		"/Applications/Vivaldi.app"	# ブラウザ。
		"/Applications/Mullvad Browser.app"	# ブラウザ。
		"/Applications/DuckDuckGo.app"	# ブラウザ。
		"/Applications/Firefox.app"	# ブラウザ。
		"/Applications/Brave Browser.app"	# ブラウザ。
		"/Applications/ProtonVPN.app"
		"/Applications/Slack.app"	# チャットアプリ。
		"/Applications/Thunderbird.app"	# メールクライアントアプリ。
		"/Applications/MacVim.app"	# エディタ。
	];

	# 最近の使用状況に基づいてスペースを自動的に再配置しない。	←☆どういう意味？
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.dock.mru-spaces
#	system.defaults.dock.mru-spaces = false;
	dock.mru-spaces = false;

	# 最近使ったアプリケーションをDockに表示しない
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.dock.show-recents
#	system.defaults.dock.show-recents = false;
	dock.show-recents = false;

	# Dockを自動的に隠さない。
#	system.defaults.dock.autohide = false;
	dock.autohide = false;

	# --- ホットコーナ ---
	# 左下(Bottom Left)のコーナーをロック画面(13)に設定
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.dock.wvous-bl-corner
#	system.defaults.dock.wvous-bl-corner = 13;
	dock.wvous-bl-corner = 13;
	#system.defaults.dock.w-bl-tr-modifier = 0;  # 修飾キーなし



	# 壁紙をクリックするとデスクトップが表示されない。
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.WindowManager.EnableStandardClickToShowDesktop
#	system.defaults.WindowManager.EnableStandardClickToShowDesktop = false;
	WindowManager.EnableStandardClickToShowDesktop = false;


	# --- 【メニューバ設定】 ---
#	system.defaults.menuExtraClock.ShowSeconds = false;
	menuExtraClock.ShowSeconds = false;
#	system.defaults.menuExtraClock.ShowDayOfMonth = true;
#	menuExtraClock.ShowDayOfMonth = true;
#	system.defaults.menuExtraClock.IsAnalog = false;
	menuExtraClock.IsAnalog = false;

	# 透明度を無効
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.universalaccess.reduceTransparency
#	system.defaults.universalaccess.reduceTransparency = true;
#	universalaccess.reduceTransparency = true;

	# ステータスアイコンの周りにパディングを設定
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.NSGlobalDomain.NSStatusItemSelectionPadding
	#system.defaults.NSGlobalDomain.NSStatusItemSelectionPadding

	# ステータスアイコン間の間隔を設定
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.NSGlobalDomain.NSStatusItemSpacing
	#system.defaults.NSGlobalDomain.NSStatusItemSpacing

	# 24時間表記の時計に設定。
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.menuExtraClock.Show24Hour
#	system.defaults.menuExtraClock.Show24Hour = true;
	menuExtraClock.Show24Hour = true;
	# 有効にすると、時計のインジケーター（デフォルトではコロン）が1秒ごとに点滅します。デフォルト値は null です。
	#system.defaults.menuExtraClock.FlashDateSeparators = false;

	# 曜日表記の時計に設定。
#	system.defaults.menuExtraClock.ShowDayOfWeek = true;
	menuExtraClock.ShowDayOfWeek = true;

	# バッテリー残量をパーセント表示(デフォルト：非表示)。
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.controlcenter.BatteryShowPercentage
	# ※macOS Sonoma以降は別途設定が必要な場合あり。
#	system.defaults.controlcenter.BatteryShowPercentage = true;
#	controlcenter.BatteryShowPercentage = true;	# 表示するはずなのに、しないぞ？
	controlcenter.BatteryShowPercentage = false;	# 表示しないのが正解なのだが・・・どうなることやら。

	# Bluetoothコントロールを表示
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.controlcenter.Bluetooth
#	system.defaults.controlcenter.Bluetooth = true;
	controlcenter.Bluetooth = true;	# なんで表示しないの？


	# --- 【一般設定】 ---
	# --- === 言語と地域設定 === ---
	# 摂氏(℃)設定。
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.NSGlobalDomain.AppleTemperatureUnit
#	system.defaults.NSGlobalDomain.AppleTemperatureUnit = "Celsius";
	NSGlobalDomain.AppleTemperatureUnit = "Celsius";

	# 測定単位としてセンチメートルかインチを選ぶ。
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.NSGlobalDomain.AppleMeasurementUnits
#	system.defaults.NSGlobalDomain.AppleMeasurementUnits = "Centimeters";
	NSGlobalDomain.AppleMeasurementUnits = "Centimeters";

	# メートル法を使用
	#古い設定方法であるため、コメントアウト	system.defaults.NSGlobalDomain.AppleMetricUnits = true;


	# カレンダーで週を開始する日を設定(日曜日)。
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.iCal._first_day_of_week_
#err	system.defaults.iCal = {
#err		"first day of week" = "Sunday";
#err	};
#	system.defaults.iCal."first day of week" = "Sunday";
	iCal."first day of week" = "Sunday";


	# 月の日を表示。
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.menuExtraClock.ShowDayOfMonth
#err	system.defaults.menuExtraClock.ShowDayOfMonth = true;
	menuExtraClock.ShowDayOfMonth = true;
#err	system.defaults.menuExtraClock = {
#err		ShowDayOfMonth = true;
#err	};

	# 曜日を表示。
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.menuExtraClock.ShowDayOfWeek
#err	system.defaults.menuExtraClock.ShowDayOfWeek = true;
#	menuExtraClock.ShowDayOfWeek = true;



	# --- 【外観設定】 ---
	# --- スクロールバー設定 ---
	# スクロールバーの表示設定
	# "Automatic" | "WhenScrolling" | "Always"
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.NSGlobalDomain.AppleShowScrollBars
#err	system.defaults.NSGlobalDomain.AppleShowScrollBars = "Always";
	NSGlobalDomain.AppleShowScrollBars = "Always";
	
	# スクロールバーをクリックした時の動作
	# "JumpToNextPage" | "JumpToHere"
	# JumpToHere = クリックした部分へジャンプ
#err	system.defaults.NSGlobalDomain.NSScrollAnimationEnabled = false;
	NSGlobalDomain.NSScrollAnimationEnabled = false;
	#上とどっちがいいのか？	system.defaults.NSGlobalDomain.AppleScrollerPagingBehavior = true;
	# ※スクロールバーのクリック動作は現在のnix-darwinでは直接指定できない場合があるため、defaultsコマンドで設定が必要な可能性あり。
	# スクロールバーのクリック動作を「クリックした部分へジャンプ」に設定
	#system.activationScripts.scrollbarSettings.text = ''
	#	defaults write -g AppleScrollerPagingBehavior -bool true
	#'';



	# --- 【ロック画面設定】 ---
	# === バッテリー駆動時のディスプレイオフ ===
	# バッテリー駆動時にディスプレイをオフにするまでの時間(秒)
	#	18分 = 1080秒
#err	system.defaults.dock.battery-displays-sleep = 1080;
#err	dock.battery-displays-sleep = 1080;
	# ※実際には以下の設定で管理される場合が多い
	# system.defaults.actionBattery = {
	#   displaysSleep = 18;  # 分単位
	# };

	# === 電源アダプタ接続時のディスプレイオフ ===
	#	56分 = 3360秒
#err	system.defaults.dock.ac-displays-sleep = 3360;
#err	dock.ac-displays-sleep = 3360;
	# ※同様に以下で管理される場合が多い
	# system.defaults.actionAC = {
	#   displaysSleep = 56;  # 分単位
	# };

	# 電源管理設定(PMSet)	←☆上記が駄目だった場合、こっちを使う。
	#	https://ss64.com/mac/pmset.html
#	system.activationScripts.powerSettings.text = ''
#		# バッテリー駆動時: ディスプレイオフまで18分
#		sudo pmset -b displaysleep 18
#		# 電源アダプタ接続時: ディスプレイオフまで56分
#		sudo pmset -c displaysleep 56
#	'';
#err	system.activationScripts.powerSettings.text = ''
#err		/usr/bin/pmset -b displaysleep 18
#err		/usr/bin/pmset -c displaysleep 56
#err	'';
#err	activationScripts.powerSettings.text = ''
#err		/usr/bin/pmset -b displaysleep 18
#err		/usr/bin/pmset -c displaysleep 56
#err	'';

	# ハードディスクがスリープするまでのアイドル時間(分単位)。
#err	power.sleep.harddisk = 480;

	# === スクリーンセーバー開始後のパスワード要求までの遅延 ===
	# ディスプレイオフ後の指定時間後にパスワードを要求。
	#	単位は秒
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.screensaver.askForPassword
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.screensaver.askForPasswordDelay
#err	system.defaults.screensaver.askForPassword = true;
#err	system.defaults.screensaver.askForPasswordDelay = 5;
	screensaver.askForPassword = true;
	screensaver.askForPasswordDelay = 5;

	# === ログインウィンドウにユーザのリストを表示 ===
	# ユーザが">console"と入力してコンソールにアクセスする機能を無効。
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.loginwindow.DisableConsoleAccess
#err	system.defaults.loginwindow.DisableConsoleAccess = true;
	loginwindow.DisableConsoleAccess = true;
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.loginwindow.SHOWFULLNAME
#err	system.defaults.loginwindow.SHOWFULLNAME = false;
	loginwindow.SHOWFULLNAME = false;

	# === スリープ・再起動・システム終了ボタンを表示 ===
	# 以下、デフォルトのまま。
#	system.defaults.loginwindow.PowerOffDisabledWhileLoggedIn = false;
#	system.defaults.loginwindow.RestartDisabled = false;
#	system.defaults.loginwindow.ShutdownDisabled = false;
#	system.defaults.loginwindow.SleepDisabled = false;



	# --- 【ユーザとグループ設定】 ---
	# === ゲストログインを無効化 ===
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.loginwindow.GuestEnabled
	#	※セキュリティの問題で、ゲストログインを不可にする。
#err	system.defaults.loginwindow.GuestEnabled = false;
	loginwindow.GuestEnabled = false;



	# --- 【Game Center設定】 ---
	# Game Centerを無効化
#err	system.activationScripts.gameCenter.text = ''
#err	  launchctl unload -w /System/Library/LaunchAgents/com.apple.gamed.plist 2>/dev/null || true
#err	'';



	# --- 【iCloud設定】 ---
	# デフォルトで新しいドキュメントをiCloudに保存しない。
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.NSGlobalDomain.NSDocumentSaveNewDocumentsToCloud
#err	system.defaults.NSGlobalDomain.NSDocumentSaveNewDocumentsToCloud = false;
	NSGlobalDomain.NSDocumentSaveNewDocumentsToCloud = false;


	# --- 【キーボード設定】 ---

	# 適切なコマンド キーと適切なオプション キーを交換(デフォルト：false)。
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.keyboard.swapRightCommandAndRightOption
	#system.keyboard.swapRightCommandAndRightOption

	# キーリピート開始までの遅延(短い = 早い)
	#	15 = 標準より少し早い
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.NSGlobalDomain.InitialKeyRepeat
	#system.defaults.NSGlobalDomain.InitialKeyRepeat = 25;
	# キーリピート速度(速い = 小さい値)
	#	2 = 最速に近い
	#system.defaults.NSGlobalDomain.KeyRepeat = 7;
#err	system.defaults.NSGlobalDomain.KeyRepeat = 25;
	NSGlobalDomain.KeyRepeat = 25;

	# 自動大文字開始を無効化
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.NSGlobalDomain.NSAutomaticCapitalizationEnabled
#err	system.defaults.NSGlobalDomain.NSAutomaticCapitalizationEnabled = false;
	NSGlobalDomain.NSAutomaticCapitalizationEnabled = false;

	# 自動スペル修正を無効化
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.NSGlobalDomain.NSAutomaticSpellingCorrectionEnabled
#err	system.defaults.NSGlobalDomain.NSAutomaticSpellingCorrectionEnabled = false;
	NSGlobalDomain.NSAutomaticSpellingCorrectionEnabled = false;

	# スマートダッシュ置換を無効化
#err	system.defaults.NSGlobalDomain.NSSmartQuotes = false;	存在しない設定だった(何を見て設定したんだ？)。
#err	system.defaults.NSGlobalDomain.NSAutomaticDashSubstitutionEnabled = false;
	NSGlobalDomain.NSAutomaticDashSubstitutionEnabled = false;

	# インライン予測テキストを無効化
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.NSGlobalDomain.NSAutomaticInlinePredictionEnabled
#err	system.defaults.NSGlobalDomain.NSAutomaticInlinePredictionEnabled = false;
	NSGlobalDomain.NSAutomaticInlinePredictionEnabled = false;

	# スマートなピリオド置換を無効化
#err	system.defaults.NSGlobalDomain.NSAutomaticPeriodSubstitutionEnabled = false;
	NSGlobalDomain.NSAutomaticPeriodSubstitutionEnabled = false;

	# スマート引用符を無効化
#err	system.defaults.NSGlobalDomain.NSSmartDashes = false;	存在しない設定だった(何を見て設定したんだ？)。
#err	system.defaults.NSGlobalDomain.NSAutomaticQuoteSubstitutionEnabled = false;
	NSGlobalDomain.NSAutomaticQuoteSubstitutionEnabled = false;
	#	現行OSでは有効化していると思うが、とりあえず無効化で設定してみる。

	# Fnキーの動作を変更(ファンクションキー扱いしない動作)
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.NSGlobalDomain._com.apple.keyboard.fnState_
#err	system.defaults.NSGlobalDomain."com.apple.keyboard.fnState" = false;
	NSGlobalDomain."com.apple.keyboard.fnState" = false;

	# キーボードナビゲーションを有効化(画面操作をTabキーから移動可能になる)。
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.NSGlobalDomain.AppleKeyboardUIMode
#err	system.defaults.NSGlobalDomain.AppleKeyboardUIMode = 2;
	NSGlobalDomain.AppleKeyboardUIMode = 2;

	# 押し続け機能を有効(デフォルト：有効)
	#system.defaults.NSGlobalDomain.ApplePressAndHoldEnabled = true;
	NSGlobalDomain.ApplePressAndHoldEnabled = true;


	# --- 【マウス設定】 ---
	# マウスの追跡速度を設定(デフォルト-1.0)。
	#	https://support.apple.com/ja-jp/guide/mac-help/mh29222/26/mac/26
	#	詳細設定-オプション-ポインタを加速
	#system.defaults.".GlobalPreferences"."com.apple.mouse.scaling" = 
#err	system.defaults.".GlobalPreferences"."com.apple.mouse.scaling" = 2.5;
	".GlobalPreferences"."com.apple.mouse.scaling" = 2.5;


	# --- 【トラックパッド設定】 ---
	# ---> ポイントとクリック <---
	# 軌道の速さ(0〜3の値)
#err	system.defaults.NSGlobalDomain."com.apple.trackpad.scaling" = 1.5;
	NSGlobalDomain."com.apple.trackpad.scaling" = 1.5;


	# 副ボタンのクリックを有効化(2本指のタップ/クリック)
#err	system.defaults.trackpad.TrackpadRightClick = true;
	trackpad.TrackpadRightClick = true;

	# トラックパッドのタップ動作を設定(デフォルト：タップしてクリック)。
#err	system.defaults.NSGlobalDomain."com.apple.mouse.tapBehavior" = false;
#err	NSGlobalDomain."com.apple.mouse.tapBehavior" = false;
#err	system.activationScripts.tapBehavior.text = ''
#err		defaults write NSGlobalDomain com.apple.mouse.tapBehavior -int 0
#err	'';

	# “OneButton”: タップは左クリックです。 “TwoButton”: 左を許可- そして右クリック。
	#system.defaults.magicmouse.MouseButtonMode

	# サイレントクリックを有効にするには0・無効1(デフォルト：1)。
	#system.defaults.trackpad.ActuationStrength = 0;

	# タップでクリックを有効化
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.trackpad.Clicking
	#system.defaults.trackpad.Clicking = true;
	# タップを無効のまま。
#err	system.defaults.trackpad.Clicking = false;	# 無効化。
	trackpad.Clicking = false;	# 無効化。

	# ---> スクロールとズーム <---
	# スクロールの方向(ナチュラルスクロール)
#err	system.defaults.NSGlobalDomain."com.apple.swipescrolldirection" = true;
	NSGlobalDomain."com.apple.swipescrolldirection" = true;

	# ズームインとズームアウトのために2本指のピンチジェスチャを有効。
	#system.defaults.trackpad.TrackpadPinch = true;

	# 2本の指でダブルタップするときにスマートズームを有効(デフォルト：無効false)。
	#system.defaults.trackpad.TrackpadTwoFingerDoubleTapGesture = true;

	# 2本指回転ジェスチャーを有効(デフォルト：無効false)。
#err	system.defaults.trackpad.TrackpadRotate = true;
	trackpad.TrackpadRotate = true;

	# ---> その他のジェスチャ <---

	# 右端から2本指でスワイプするジェスチャーを有効(デフォルト：無効0)
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.trackpad.TrackpadTwoFingerFromRightEdgeSwipeGesture
#err	system.defaults.trackpad.TrackpadTwoFingerFromRightEdgeSwipeGesture = 3;
	trackpad.TrackpadTwoFingerFromRightEdgeSwipeGesture = 3;

	# トラックパッドジェスチャ(3本指または4本指の垂直スワイプ)を有効にしてミッションコントロールを表示する。
#err	system.defaults.dock.showMissionControlGestureEnabled = true;
	dock.showMissionControlGestureEnabled = true;

	# 3本指の水平スワイプジェスチャを有効(デフォルト：2)。
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.trackpad.TrackpadThreeFingerHorizSwipeGesture
	#system.defaults.trackpad.TrackpadThreeFingerHorizSwipeGesture = 2;

	# 3本指のタップジェスチャを有効(デフォルト：2)。
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.trackpad.TrackpadThreeFingerTapGesture
	#system.defaults.trackpad.TrackpadThreeFingerTapGesture = 2;



	# --- 【Finder設定】 ---
	# ファインダー サイドバー アイコンのサイズを設定(1小・2中・3大)デフォルト3。
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.NSGlobalDomain.NSTableViewDefaultSizeMode
	#system.defaults.NSGlobalDomain.NSTableViewDefaultSizeMode = 2;

	# 保存パネル(保存ダイアログボックス)を常に展開状態で開く
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.NSGlobalDomain.NSNavPanelExpandedStateForSaveMode2
#err	system.defaults.NSGlobalDomain.NSNavPanelExpandedStateForSaveMode2 = true;
	NSGlobalDomain.NSNavPanelExpandedStateForSaveMode2 = true;

	# デフォルトで展開された印刷パネルを使用するかどうか(デフォルト：false)。
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.NSGlobalDomain.PMPrintingExpandedStateForPrint2
	#system.defaults.NSGlobalDomain.PMPrintingExpandedStateForPrint2

	# すべてのファイル拡張子を表示
	#system.defaults.finder.AppleShowAllExtensions = true;
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.NSGlobalDomain.AppleShowAllExtensions
	# Finderを含むそれ以外以外(システム全体のデフォルト値)も制御。
#err	system.defaults.NSGlobalDomain.AppleShowAllExtensions = true;
	NSGlobalDomain.AppleShowAllExtensions = true;

	# ファイルのファイル拡張子を変更するときに警告を表示しない。
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.finder.FXEnableExtensionChangeWarning
#err	system.defaults.finder.FXEnableExtensionChangeWarning = false;
	finder.FXEnableExtensionChangeWarning = false;

	# 隠しファイルを表示
#err	system.defaults.finder.AppleShowAllFiles = true;
	finder.AppleShowAllFiles = true;
	#system.defaults.NSGlobalDomain.AppleShowAllFiles = true;	# システム全体のデフォルト値

	# ファインダーウィンドウにPathバーを表示。
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.finder.ShowPathbar
#err	system.defaults.finder.ShowPathbar = true;
	finder.ShowPathbar = true;


	# ファインダーウィンドウの下部に、ステータスバーを表示。
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.finder.ShowStatusBar
#err	system.defaults.finder.ShowStatusBar = true;
	finder.ShowStatusBar = true;


	# 新規Finderウィンドウで表示する場所(デスクトップフォルダ)。
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.finder.NewWindowTarget
#err	system.defaults.finder.NewWindowTarget = "Home";
#	finder.NewWindowTarget = "Home";
	finder.NewWindowTarget = "Desktop";


	# ファイル検索時のデフォルト範囲(現在のフォルダ)
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.finder.FXDefaultSearchScope
#err	system.defaults.finder.FXDefaultSearchScope = "SCcf";
	finder.FXDefaultSearchScope = "SCcf";

	# リスト表示をデフォルトにする
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.finder.FXEnableExtensionChangeWarning
#err	system.defaults.finder.FXPreferredViewStyle = "Nlsv";
	finder.FXPreferredViewStyle = "Nlsv";

	# ゴミ箱を空にする前の警告を無効化
	#system.defaults.finder.WarnOnEmptyTrash = false;

	# デスクトップにアイコンを表示しない
	# system.defaults.finder.CreateDesktop = false;

	# デスクトップにハードディスクを表示(デフォルト：非表示)。
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.finder.ShowHardDrivesOnDesktop
	#system.defaults.finder.ShowHardDrivesOnDesktop = true;

	# 接続されているサーバーをデスクトップに表示。
	#	https://nix-darwin.github.io/nix-darwin/manual/index.html#opt-system.defaults.finder.ShowMountedServersOnDesktop
#err	system.defaults.finder.ShowMountedServersOnDesktop = true;
	finder.ShowMountedServersOnDesktop = true;



};
}
