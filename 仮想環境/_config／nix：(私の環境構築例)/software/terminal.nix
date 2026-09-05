{
	system.defaults.CustomUserPreferences = {
		"com.apple.Terminal" = {

#			system.defaults.CustomUserPreferences."com.apple.Terminal" = {
			# アプリ全体設定
			"Default Window Settings" = "Basic";
			"Startup Window Settings" = "Basic";
			"Man Page Window Settings" = "Man Page";
			SecureKeyboardEntry = false;

		# ※以下、既存のプロファイルが削除されてしまい、新しくプロファイルとして作られるため、コメントアウト。
			# "Window Settings"配下のプロファイル個別設定
			#"Window Settings" = {
			#	"Basic" = {
			#		# デフォルトプロファイル
			#		FontAntialias = true;
			#		FontWidthSpacing = "1.004032258064516";
			#	};
			#	"Clear Dark" = {
			#		FontAntialias = true;
			#		FontWidthSpacing = "1";
			#		FontHeightSpacing = "1";
			#		columnCount = 120;
			#		rowCount = 30;
			#		BackgroundBlur = "0.5";
			#		BackgroundBlurInactive = false;
			#		BackgroundSettingsForInactiveWindows = true;
			#		DynamicANSIForegroundColors = false;
			#	};
			#	"Clear Light" = {
			#		# Clear Darkとの違い：EnableSmoothResizing = 0 が追加されている点のみ。
			#		# また CursorColor がバイナリで設定済み。
			#		FontAntialias = true;
			#		FontWidthSpacing = "1";
			#		FontHeightSpacing = "1";
			#		columnCount = 120;
			#		rowCount = 30;
			#		BackgroundBlur = "0.5";
			#		BackgroundBlurInactive = false;
			#		BackgroundSettingsForInactiveWindows = true;
			#		DynamicANSIForegroundColors = false;
			#		EnableSmoothResizing = false;
			#	};
			#	"Grass" = {
			#		# CursorType = 0 はブロック型カーソル。
			#		FontAntialias = true;
			#		CursorType = 0;
			#	};
			#	"Homebrew" = {
			#		# フォントアンチエイリアスが無効・カーソル点滅あり・背景ぼかしが非常に弱い。
			#		FontAntialias = false;
			#		BackgroundBlur = "0.2008558667442772";
			#		CursorBlink = true;
			#		CursorType = 0;
			#	};
			#	"Man Page" = {
			#		# manコマンド専用。行数が48と多い(通常30より大きい)。
			#		FontAntialias = true;
			#		FontWidthSpacing = "1.004032258064516";
			#		rowCount = 48;
			#	};
			#	"Novel" = {
			#		# タイトルバーにプロファイル名を表示しない設定。
			#		FontAntialias = true;
			#		ShowWindowSettingsNameInTitle = false;
			#	};
			#	"Ocean" = {
			#		# fontAllowsDisableAntialias = 0 は、アンチエイリアスを無効化できない制約付き。
			#		FontAntialias = true;
			#		FontWidthSpacing = "0.9959677419354839";
			#		fontAllowsDisableAntialias = false;
			#	};
			#	"Pro" = {
			#		# アンチエイリアス無効・シェル終了時もウィンドウを閉じない(shellExitAction = 2)。
			#		FontAntialias = false;
			#		FontWidthSpacing = "0.9959677419354839";
			#		BackgroundBlur = 0;
			#		ShowWindowSettingsNameInTitle = false;
			#		shellExitAction = 2;
			#	};
			#	"Red Sands" = {
			#		# CursorType = 1 は縦棒型カーソル。
			#		FontAntialias = true;
			#		FontWidthSpacing = "1.004032258064516";
			#		CursorType = 1;
			#		fontAllowsDisableAntialias = false;
			#	};
			#	"Silver Aerogel" = {
			#		# 背景ぼかしが最大(1)・非アクティブ時の透明度が0.5。
			#		FontAntialias = true;
			#		FontWidthSpacing = "1.004032258064516";
			#		BackgroundBlur = 1;
			#		BackgroundBlurInactive = false;
			#		BackgroundSettingsForInactiveWindows = true;
			#		BackgroundAlphaInactive = "0.5";
			#	};
			#	"Solid Colors" = {
			#		# 最小限の設定のみ。背景画像のブックマークがバイナリで存在するが、Nixでは管理不可。
			#		FontAntialias = true;
			#		FontWidthSpacing = "1.004032258064516";
			#	};

			#};
#			};

		};
	};
}



#```terminal
#	$ mdls -name kMDItemCFBundleIdentifier /System/Applications/Utilities/Terminal.app
#	kMDItemCFBundleIdentifier = "com.apple.Terminal"
#	$ defaults read com.apple.Terminal
#	{
#	    "Default Window Settings" = Basic;
#	    DefaultProfilesVersion = 2;
#	    HasMigratedDefaults = 1;
#	    LastTerminalStartTime = "2026-07-05 06:43:56 +0000";
#	    "Man Page Window Settings" = "Man Page";
#	    NSNavPanelExpandedSizeForOpenMode = "{800, 448}";
#	    NSOSPLastRootDirectory = {length = 784, bytes = 0x626f6f6b 10030000 00000510 40000000 ... a0010000 00000000 };
#	    "NSSplitView Subview Frames NSColorPanelSplitView" =     (
#	        "0.000000, 0.000000, 255.000000, 357.000000, NO, NO",
#	        "0.000000, 358.000000, 255.000000, 43.000000, NO, NO"
#	    );
#	    "NSToolbar Configuration com.apple.NSColorPanel" =     {
#	        "TB Is Shown" = 1;
#	    };
#	    "NSWindow Frame NSColorPanel" = "183 200 255 217 0 0 1512 944 ";
#	    "NSWindow Frame NSNavPanelAutosaveName" = "916 427 346 182 0 0 1512 948 ";
#	    "NSWindow Frame New Command Panel" = "232 423 499 128 0 0 1512 944 ";
#	    "NSWindow Frame TTAppPreferences" = "51 290 667 572 0 0 1512 949 ";
#	    "NSWindow Frame TTWindow" = "562 103 975 833 0 0 1512 949 ";
#	    "NSWindow Frame TTWindow Basic" = "42 564 597 385 0 0 1512 949 ";
#	    "NSWindow Frame TTWindow Grass" = "174 573 585 371 0 0 1512 944 ";
#	    "NSWindow Frame TTWindow Homebrew" = "520 87 982 861 0 0 1512 949 ";
#	    "NSWindow Frame TTWindow Man Page" = "325 74 1138 861 0 0 1512 944 ";
#	    "NSWindow Frame TTWindow Novel" = "752 125 1194 819 0 0 1512 944 ";
#	    "NSWindow Frame TTWindow Pro" = "780 116 1243 819 0 0 1512 944 ";
#	    "NSWindow Frame TTWindow Red Sands" = "711 114 1257 802 0 0 1512 944 ";
#	    ProfileCurrentVersion = "2.09";
#	    SecureKeyboardEntry = 0;
#	    Shell = "";
#	    "Startup Window Settings" = Basic;
#	    "TTAppPreferences Selected Tab" = 1;
#	    TTSettingsSnapshotSent = 1;
#	    "Window Settings" =     {
#	        Basic =         {
#	            Font = {length = 267, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000cf };
#	            FontAntialias = 1;
#	            FontWidthSpacing = "1.004032258064516";
#	            ProfileCurrentVersion = "2.09";
#	            name = Basic;
#	            type = "Window Settings";
#	        };
#	        "Clear Dark" =         {
#	            ANSIBlackColor = {length = 273, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000d8 };
#	            ANSIBlueColor = {length = 274, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000d9 };
#	            ANSIBrightBlackColor = {length = 274, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000d9 };
#	            ANSIBrightBlueColor = {length = 274, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000d9 };
#	            ANSIBrightCyanColor = {length = 274, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000d9 };
#	            ANSIBrightGreenColor = {length = 274, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000d9 };
#	            ANSIBrightMagentaColor = {length = 273, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000d8 };
#	            ANSIBrightRedColor = {length = 272, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000d7 };
#	            ANSIBrightWhiteColor = {length = 274, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000d9 };
#	            ANSIBrightYellowColor = {length = 274, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000d9 };
#	            ANSICyanColor = {length = 273, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000d8 };
#	            ANSIGreenColor = {length = 274, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000d9 };
#	            ANSIMagentaColor = {length = 274, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000d9 };
#	            ANSIRedColor = {length = 274, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000d9 };
#	            ANSIWhiteColor = {length = 274, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000d9 };
#	            ANSIYellowColor = {length = 273, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000d8 };
#	            BackgroundBlur = "0.5";
#	            BackgroundBlurInactive = 0;
#	            BackgroundColor = {length = 279, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000de };
#	            BackgroundSettingsForInactiveWindows = 1;
#	            DynamicANSIForegroundColors = 0;
#	            Font = {length = 277, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000d9 };
#	            FontAntialias = 1;
#	            FontHeightSpacing = 1;
#	            FontWidthSpacing = 1;
#	            ProfileCurrentVersion = "2.09";
#	            SelectionColor = {length = 273, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000d8 };
#	            TextBoldColor = {length = 274, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000d9 };
#	            TextColor = {length = 274, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000d9 };
#	            columnCount = 120;
#	            name = "Clear Dark";
#	            rowCount = 30;
#	            type = "Window Settings";
#	        };
#	        "Clear Light" =         {
#	            ANSIBlackColor = {length = 274, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000d9 };
#	            ANSIBlueColor = {length = 273, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000d8 };
#	            ANSIBrightBlackColor = {length = 274, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000d9 };
#	            ANSIBrightBlueColor = {length = 274, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000d9 };
#	            ANSIBrightCyanColor = {length = 274, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000d9 };
#	            ANSIBrightGreenColor = {length = 274, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000d9 };
#	            ANSIBrightMagentaColor = {length = 273, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000d8 };
#	            ANSIBrightRedColor = {length = 272, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000d7 };
#	            ANSIBrightWhiteColor = {length = 274, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000d9 };
#	            ANSIBrightYellowColor = {length = 274, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000d9 };
#	            ANSICyanColor = {length = 274, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000d9 };
#	            ANSIGreenColor = {length = 274, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000d9 };
#	            ANSIMagentaColor = {length = 274, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000d9 };
#	            ANSIRedColor = {length = 274, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000d9 };
#	            ANSIWhiteColor = {length = 265, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000d0 };
#	            ANSIYellowColor = {length = 273, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000d8 };
#	            BackgroundBlur = "0.5";
#	            BackgroundBlurInactive = 0;
#	            BackgroundColor = {length = 3586, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 00000d8e };
#	            BackgroundSettingsForInactiveWindows = 1;
#	            CursorColor = {length = 4966, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000012ee };
#	            DynamicANSIForegroundColors = 0;
#	            EnableSmoothResizing = 0;
#	            Font = {length = 277, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000d9 };
#	            FontAntialias = 1;
#	            FontHeightSpacing = 1;
#	            FontWidthSpacing = 1;
#	            ProfileCurrentVersion = "2.09";
#	            SelectionColor = {length = 274, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000d9 };
#	            TextBoldColor = {length = 274, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000d9 };
#	            TextColor = {length = 274, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000d9 };
#	            columnCount = 120;
#	            name = "Clear Light";
#	            rowCount = 30;
#	            type = "Window Settings";
#	        };
#	        Grass =         {
#	            BackgroundColor = {length = 267, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000d2 };
#	            CursorColor = {length = 259, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000ca };
#	            CursorType = 0;
#	            Font = {length = 260, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000c8 };
#	            FontAntialias = 1;
#	            ProfileCurrentVersion = "2.09";
#	            SelectionColor = {length = 268, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000d3 };
#	            TextBoldColor = {length = 258, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000c9 };
#	            TextColor = {length = 259, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000ca };
#	            name = Grass;
#	            type = "Window Settings";
#	        };
#	        Homebrew =         {
#	            ANSIBlueColor = {length = 990, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 0000036a };
#	            BackgroundBlur = "0.2008558667442772";
#	            BackgroundColor = {length = 1045, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000003a1 };
#	            CursorBlink = 1;
#	            CursorColor = {length = 268, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000d3 };
#	            CursorType = 0;
#	            Font = {length = 263, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000cb };
#	            FontAntialias = 0;
#	            ProfileCurrentVersion = "2.09";
#	            SelectionColor = {length = 265, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000d0 };
#	            TextBoldColor = {length = 239, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000b6 };
#	            TextColor = {length = 269, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000d4 };
#	            name = Homebrew;
#	            type = "Window Settings";
#	        };
#	        "Man Page" =         {
#	            BackgroundColor = {length = 273, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000d8 };
#	            Font = {length = 267, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000cf };
#	            FontAntialias = 1;
#	            FontWidthSpacing = "1.004032258064516";
#	            ProfileCurrentVersion = "2.09";
#	            SelectionColor = {length = 265, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000d0 };
#	            TextBoldColor = {length = 322, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000ff };
#	            TextColor = {length = 322, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000ff };
#	            name = "Man Page";
#	            rowCount = 48;
#	            type = "Window Settings";
#	        };
#	        Novel =         {
#	            BackgroundColor = {length = 261, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000cc };
#	            CursorColor = {length = 277, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000dc };
#	            Font = {length = 260, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000c8 };
#	            FontAntialias = 1;
#	            ProfileCurrentVersion = "2.09";
#	            SelectionColor = {length = 279, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000de };
#	            ShowWindowSettingsNameInTitle = 0;
#	            TextBoldColor = {length = 262, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000cd };
#	            TextColor = {length = 268, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000d3 };
#	            name = Novel;
#	            type = "Window Settings";
#	        };
#	        Ocean =         {
#	            BackgroundColor = {length = 268, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000d3 };
#	            Font = {length = 267, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000cf };
#	            FontAntialias = 1;
#	            FontWidthSpacing = "0.9959677419354839";
#	            ProfileCurrentVersion = "2.09";
#	            SelectionColor = {length = 258, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000c9 };
#	            TextBoldColor = {length = 237, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000b4 };
#	            TextColor = {length = 237, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000b4 };
#	            fontAllowsDisableAntialias = 0;
#	            name = Ocean;
#	            type = "Window Settings";
#	        };
#	        Pro =         {
#	            BackgroundBlur = 0;
#	            BackgroundColor = {length = 248, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000bf };
#	            CursorColor = {length = 246, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000bd };
#	            Font = {length = 259, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000c7 };
#	            FontAntialias = 0;
#	            FontWidthSpacing = "0.9959677419354839";
#	            ProfileCurrentVersion = "2.09";
#	            SelectionColor = {length = 246, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000bd };
#	            ShowWindowSettingsNameInTitle = 0;
#	            TextBoldColor = {length = 237, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000b4 };
#	            TextColor = {length = 246, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000bd };
#	            name = Pro;
#	            shellExitAction = 2;
#	            type = "Window Settings";
#	        };
#	        "Red Sands" =         {
#	            BackgroundColor = {length = 279, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000de };
#	            CursorColor = {length = 237, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000b4 };
#	            CursorType = 1;
#	            Font = {length = 267, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000cf };
#	            FontAntialias = 1;
#	            FontWidthSpacing = "1.004032258064516";
#	            ProfileCurrentVersion = "2.09";
#	            SelectionColor = {length = 270, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000d5 };
#	            TextBoldColor = {length = 263, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000ce };
#	            TextColor = {length = 268, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000d3 };
#	            fontAllowsDisableAntialias = 0;
#	            name = "Red Sands";
#	            type = "Window Settings";
#	        };
#	        "Silver Aerogel" =         {
#	            BackgroundAlphaInactive = "0.5";
#	            BackgroundBlur = 1;
#	            BackgroundBlurInactive = 0;
#	            BackgroundColor = {length = 363, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 00000105 };
#	            BackgroundSettingsForInactiveWindows = 1;
#	            CursorColor = {length = 240, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000b7 };
#	            Font = {length = 267, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000cf };
#	            FontAntialias = 1;
#	            FontWidthSpacing = "1.004032258064516";
#	            ProfileCurrentVersion = "2.09";
#	            SelectionColor = {length = 271, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000d6 };
#	            TextBoldColor = {length = 322, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000ff };
#	            TextColor = {length = 322, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000ff };
#	            name = "Silver Aerogel";
#	            type = "Window Settings";
#	        };
#	        "Solid Colors" =         {
#	            BackgroundColor = {length = 322, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000ff };
#	            BackgroundImageBookmark = {length = 746, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 0000029a };
#	            CursorColor = {length = 360, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 00000102 };
#	            Font = {length = 267, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000cf };
#	            FontAntialias = 1;
#	            FontWidthSpacing = "1.004032258064516";
#	            ProfileCurrentVersion = "2.09";
#	            TextBoldColor = {length = 322, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000ff };
#	            TextColor = {length = 322, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000ff };
#	            name = "Solid Colors";
#	            type = "Window Settings";
#	        };
#	    };
#	}
#	$
#```
