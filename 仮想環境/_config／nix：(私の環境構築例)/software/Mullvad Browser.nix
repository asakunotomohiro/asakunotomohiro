{
	system.defaults.CustomUserPreferences = {
		"net.mullvad.mullvadbrowser" = {
		}
	}
}



#```terminal
#	$ mdls -name kMDItemCFBundleIdentifier /Applications/Mullvad\ Browser.app 
#	kMDItemCFBundleIdentifier = "net.mullvad.mullvadbrowser"
#	$ defaults read net.mullvad.mullvadbrowser
#	{
#	    NSColorPanelMode = 5;
#	    NSColorPickerPreferredRGBEntryMode = 2;
#	    NSFullScreenMenuItemEverywhere = 0;
#	    NSNavPanelExpandedSizeForOpenMode = "{880, 448}";
#	    NSOSPLastRootDirectory = {length = 684, bytes = 0x929f9f9b ac020000 00000510 40000000 ... 04000000 00000000 };
#	    "NSSplitView Subview Frames NSColorPanelSplitView" =     (
#	        "0.000000, 0.000000, 230.000000, 262.000000, NO, NO",
#	        "0.000000, 263.000000, 230.000000, 67.000000, NO, NO"
#	    );
#	    "NSToolbar Configuration com.apple.NSColorPanel" =     {
#	        "TB Is Shown" = 1;
#	    };
#	    NSTreatUnknownArgumentsAsOpen = NO;
#	    "NSWindow Frame NSColorPanel" = "1255 290 250 292 0 0 1512 949 ";
#	    "NSWindow Frame NSNavPanelAutosaveName" = "571 456 370 123 0 0 789 948 ";
#	}
#	$
#```
