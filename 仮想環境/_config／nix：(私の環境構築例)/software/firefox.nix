{
	system.defaults.CustomUserPreferences = {
		"org.mozilla.firefox" = {
		}
	}
}



#```terminal
#	$ mdls -name kMDItemCFBundleIdentifier /Applications/Firefox.app
#	kMDItemCFBundleIdentifier = "org.mozilla.firefox"
#	$ defaults read org.mozilla.firefox
#	{
#	    NSFullScreenMenuItemEverywhere = 0;
#	    NSNavPanelExpandedSizeForOpenMode = "{1174, 448}";
#	    NSOSPLastRootDirectory = {length = 688, bytes = 0x626f6f6b b0020000 00000510 40000000 ... 04000000 00000000 };
#	    NSTreatUnknownArgumentsAsOpen = NO;
#	    "NSWindow Frame NSNavPanelAutosaveName" = "169 123 9876 448 0 0 4567 948 ";
#	}
#	$
#```
