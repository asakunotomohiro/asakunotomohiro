{
	system.defaults.CustomUserPreferences = {
		"com.vivaldi.Vivaldi" = {
		}
	}
}



#```terminal
#	$ mdls -name kMDItemCFBundleIdentifier /Applications/Vivaldi.app
#	kMDItemCFBundleIdentifier = "com.vivaldi.Vivaldi"
#	$ defaults read com.vivaldi.Vivaldi
#	{
#	    LastRunAppBundlePath = "/Applications/Vivaldi.app";
#	    NSNavPanelExpandedSizeForOpenMode = "{1244, 448}";
#	    NSOSPLastRootDirectory = {length = 688, bytes = 0x626f6f6b b0020000 00000510 40000000 ... 04000000 00000000 };
#	    "NSWindow Frame NSNavPanelAutosaveName" = "582 419 346 182 0 0 1512 948 ";
#	    SUAutomaticallyUpdate = 1;
#	    SUHasLaunchedBefore = 1;
#	    SULastCheckTime = "2026-07-05 04:46:17 +0000";
#	    SUUpdateGroupIdentifier = 93204505;
#	}
#	$
#	$ cat ~/Library/Application\ Support/Vivaldi/Default/Preferences | python3 -m json.tool
#	{
#	　　　・
#	　　　・
#	　　　・
#	}
#	$
#```
