{
	system.defaults.CustomUserPreferences = {
		"org.mozilla.thunderbird" = {
			# 以下のファイルで復元すること。
			#	Thunderbird_profile_backup.zip
		}
	}
}



#```terminal
#	$ mdls -name kMDItemCFBundleIdentifier /Applications/Thunderbird.app
#	kMDItemCFBundleIdentifier = "org.mozilla.thunderbird"
#	$ defaults read org.mozilla.thunderbird
#	{
#	    NSColorPanelMode = 6;
#	    NSColorPickerPreferredRGBEntryMode = 2;
#	    NSFullScreenMenuItemEverywhere = 0;
#	    NSNavPanelExpandedSizeForOpenMode = "{1137, 448}";
#	    NSOSPLastRootDirectory = {length = 796, bytes = 0x929f9f9b 1c030000 00000510 40000000 ... ac010000 00000000 };
#	    "NSSplitView Subview Frames NSColorPanelSplitView" =     (
#	        "0.000000, 0.000000, 228.000000, 258.000000, NO, NO",
#	        "0.000000, 259.000000, 228.000000, 48.000000, NO, NO"
#	    );
#	    "NSToolbar Configuration com.apple.NSColorPanel" =     {
#	        "TB Is Shown" = 1;
#	    };
#	    NSTreatUnknownArgumentsAsOpen = NO;
#	    "NSWindow Frame NSColorPanel" = "0 166 228 567 0 0 1234 944 ";
#	    "NSWindow Frame NSNavPanelAutosaveName" = "521 123 469 456 0 0 1512 944 ";
#	}
#	$
#```
