{
	system.defaults.CustomUserPreferences = {
		"com.brave.Browser" = {
		}
	}
}



#```terminal
#	$ mdls -name kMDItemCFBundleIdentifier /Applications/Brave\ Browser.app
#	kMDItemCFBundleIdentifier = "com.brave.Browser"
#	$ defaults read com.brave.Browser
#	{
#	    LastRunAppBundlePath = "/Applications/Brave Browser.app";
#	    NSNavPanelExpandedSizeForOpenMode = "{1338, 698}";
#	    NSOSPLastRootDirectory = {length = 688, bytes = 0x626f6f6b b0020000 00000510 40000000 ... 04000000 00000000 };
#	    "NSWindow Frame NSNavPanelAutosaveName" = "119 77 1338 698 0 0 1234 948 ";
#	    "NSWindow Frame NSSpellCheckerSpellingPanel" = "414 375 431 289 0 0 1234 948 ";
#	    "NSWindow Frame NSSpellCheckerSubstitutionsPanel2" = "692 400 400 400 0 0 1512 949 ";
#	    "NSWindow Frame SUAutomaticUpdateAlert" = "-382 576 616 180 0 0 1234 944 ";
#	    "NSWindow Frame SUStatusFrame" = "17 765 400 139 0 0 1512 949 ";
#	    "NSWindow Frame SUUpdateAlert" = "445 123 621 456 0 0 7890 949 ";
#	    SUAutomaticallyUpdate = 1;
#	    SUEnableAutomaticChecks = 1;
#	    SUHasLaunchedBefore = 1;
#	    SULastCheckTime = "2026-07-05 09:02:04 +0000";
#	    SUScheduledCheckInterval = 10800;
#	    SUUpdateGroupIdentifier = 2695578411;
#	    SUUpdateRelaunchingMarker = 0;
#	}
#	$
#```
