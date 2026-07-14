{ lib, ... }:
#{ config, lib, pkgs, ... }:

{
	home.activation.safariDefaults =
		lib.hm.dag.entryAfter [ "writeBoundary" ] ''
			#	https://macos-defaults.com/safari/

#	引数の渡し方が間違っている2026/07/14
#			# 一般
#			/usr/bin/defaults write com.apple.Safari AlwaysRestoreSessionAtLaunch = 1;		# 起動時にセッション復元
#			/usr/bin/defaults write com.apple.Safari utoOpenSafeDownloads = 0;				# ダウンロードの自動オープンを無効
#			/usr/bin/defaults write com.apple.Safari omePage = "";							# ホームページのURL
#			/usr/bin/defaults write com.apple.Safari ewTabBehavior = 0;						# 新規タブ=スタートページ(0=スタートページ, 1=空ページ, 2=ホームページ)。
#			/usr/bin/defaults write com.apple.Safari ewWindowBehavior = 0;					# 新規ウィンドウ=スタートページ(0=スタートページ, 1=空ページ, 2=ホームページ)。
#			/usr/bin/defaults write com.apple.Safari penNewTabsInFront = 0;					# 新規タブを背面に開く
#
#			# 表示
##			/usr/bin/defaults write com.apple.Safari howFavoritesBar-v2 = 0;					# お気に入りバーを非表示
#			/usr/bin/defaults write com.apple.Safari howFullURLInSmartSearchField = 1;			# 完全なURLを表示
#			/usr/bin/defaults write com.apple.Safari howOverlayStatusBar = 0;					# オーバーレイステータスバー非表示
##			/usr/bin/defaults write com.apple.Safari howSidebarInNewWindows = 0;				# 新規ウィンドウでサイドバーを非表示
##			/usr/bin/defaults write com.apple.Safari howRecentlyClosedTabsPreferenceKey = 0;	# 最近閉じたタブの非表示
##			/usr/bin/defaults write com.apple.Safari howTabGroupFavoritesPreferenceKey = 0;		# タブグループのお気に入り非表示
#			/usr/bin/defaults write com.apple.Safari ommand1Through9SwitchesTabs = 0;			# Cmd+1〜9でタブ切り替え無効
#
#			# プライバシー
#			/usr/bin/defaults write com.apple.Safari xcludePrivateWindowWhenRestoringSessionAtLaunch = 1;	# セッション復元時にプライベートウィンドウを除外
##			/usr/bin/defaults write com.apple.Safari penPrivateWindowWhenNotRestoringSessionAtLaunch = 0;	# セッション復元不可時にプライベートウィンドウを開く。
#			/usr/bin/defaults write com.apple.Safari rivateBrowsingRequiresAuthentication = 0;				# プライベートブラウジングにTouch ID/パスワード認証を要求(1=有効, 0=無効)。
#
#			# ダウンロード
#			/usr/bin/defaults write com.apple.Safari DownloadsClearingPolicy = 1;			# ダウンロード履歴の消去ポリシー(0=手動, 1=Safari終了時, 2=成功時)。
#
#			# 拡張機能
#			/usr/bin/defaults write com.apple.Safari ExtensionsEnabled = 1;					# 拡張機能を有効化。
#
#			# WebKit
#			/usr/bin/defaults write com.apple.Safari WebKitPreferences.applePayEnabled" = 1;							# WebサイトでのApple Payを有効化
#			/usr/bin/defaults write com.apple.Safari WebKitPreferences.applePayCapabilityDisclosureAllowed" = 0;		# WebサイトにApple Pay利用可能性を通知
#			/usr/bin/defaults write com.apple.Safari WebKitPreferences.allowsPictureInPictureMediaPlayback" = 0;		# ピクチャインピクチャ再生を無効
#			/usr/bin/defaults write com.apple.Safari WebKitPreferences.javaScriptCanOpenWindowsAutomatically" = 0;		# JavaScriptによるポップアップを無効
#			/usr/bin/defaults write com.apple.Safari WebKitPreferences.usesPageCache" = 0;								# ページキャッシュを無効
#			/usr/bin/defaults write com.apple.Safari WebKitPreferences.pushAPIEnabled" = 1;								# Push APIを有効化
#			/usr/bin/defaults write com.apple.Safari WebKitPreferences.shouldAllowUserInstalledFonts" = 0;				# ユーザインストールフォント未使用。
#			/usr/bin/defaults write com.apple.Safari WebKitPreferences.hiddenPageDOMTimerThrottlingAutoIncreases" = 1;	# バックグラウンドタブのタイマー制限を自動緩和(1=有効, 0=無効)。
#			/usr/bin/defaults write com.apple.Safari WebKitPreferences.invisibleMediaAutoplayNotPermitted" = 1;			# 不可視メディアの自動再生を禁止
#			/usr/bin/defaults write com.apple.Safari WebKitPreferences.needsStorageAccessFromFileURLsQuirk" = 0;		# file://URLからのストレージアクセスのquirk
#			/usr/bin/defaults write com.apple.Safari WebKitPreferences.shouldSuppressKeyboardInputDuringProvisionalNavigation" = 1;	# 仮ナビゲーション中のキーボード入力を抑制
#
#			# 開発者向け
#			/usr/bin/defaults write com.apple.Safari ncludeDevelopMenu = true;								# 開発メニュー表示。
##			/usr/bin/defaults write com.apple.Safari ebKitDeveloperExtrasEnabledPreferenceKey = true;		# Webインスペクタを有効化
##			/usr/bin/defaults write com.apple.Safari utoFillPasswords = true;		# パスワードの自動入力
##			/usr/bin/defaults write com.apple.Safari utoFillCreditCardData = true;		# クレジットカード情報の自動入力
##			/usr/bin/defaults write com.apple.Safari utoFillFromAddressBook = true;		# 連絡先からの自動入力
##			/usr/bin/defaults write com.apple.Safari utoFillMiscellaneousForms = true;		# その他のフォームの自動入力
	'';
}



#```terminal
#	$ defaults read com.apple.Safari
#	{
#	    AlwaysRestoreSessionAtLaunch = 1;
#	    AutoOpenSafeDownloads = 0;
#	    AutoplayPolicyWhitelistConfigurationUpdateDate = "2026-07-05 03:40:41 +0000";
#	    AutoplayQuirksWhitelistConfigurationUpdateDate = "2026-07-05 03:40:41 +0000";
#	    ClearBrowsingDataLastIntervalUsed = "all history";
#	    ClearBrowsingDataLastSelectedAllProfiles = 0;
#	    Command1Through9SwitchesTabs = 0;
#	    DateOfLastSessionStateDataCleanup = "2026-07-05 03:41:20 +0000";
#	    DidActivateReaderAtleastOnce = 1;
#	    DidClearLegacySpotlightMetadataCaches = 1;
#	    DidGrantSearchProviderAccessToWebNavigationExtensions = 1;
#	    DidMigrateAppExtensionPermissions = 1;
#	    DidMigrateDefaultsToSandboxSecureDefaults = 1;
#	    "DidMigrateDeviceIdentifier com.apple.Safari.WBSDeviceIdentifierManager.Bookmarks" = 1;
#	    "DidMigrateDeviceIdentifier com.apple.Safari.WBSDeviceIdentifierManager.DeviceUtilities" = 1;
#	    "DidMigrateDeviceIdentifier com.apple.Safari.WBSDeviceIdentifierManager.TabGroups" = 1;
#	    "DidMigrateDeviceIdentifier com.apple.Safari.WBSDeviceIdentifierManager.com.apple.Safari.DeviceUtilities" = 1;
#	    "DidMigrateDeviceIdentifier com.apple.Safari.WBSDeviceIdentifierManager.com.apple.Safari.TabGroups" = 1;
#	    DidMigrateDownloadFolderToSandbox = 1;
#	    DidMigrateLastSessionPlist = 1;
#	    DidMigrateNewBookmarkSheetToReadingListDefault = 1;
#	    DidMigrateResourcesToSandbox = 1;
#	    DidMigrateSecureDefaultsToUserDefaults = 1;
#	    DidMigrateStartPageDefaultSidebarVisibility = 1;
#	    DidMigrateToCoreSpotlightBasedHistorySearch = 1;
#	    DidMigrateToMoreRestrictiveFileURLPolicy = 1;
#	    DidMigrateWebDriverAllowRemoteAutomation = 1;
#	    DidMigrateWebExtensionSQLiteStorageToWebKit = 1;
#	    DidReportHistorySettings = 1;
#	    DidShowWhatsNewInSafari15 = 1;
#	    DidShowWhatsNewInSafari16 = 1;
#	    DidShowWhatsNewInSafari17 = 1;
#	    DidShowWhatsNewInSafari18 = 1;
#	    DidUpdateCoreSpotlightBookmarksDataOnUpgrade = 1;
#	    DownloadsClearingPolicy = 1;
#	    ExcludePrivateWindowWhenRestoringSessionAtLaunch = 1;
#	    ExtensionsEnabled = 1;
#	    "ExtensionsToolbarConfiguration BrowserStandaloneTabBarToolbarIdentifier-v2" =     {
#	        OrderedToolbarItemIdentifiers =         (
#	            CombinedSidebarTabGroupToolbarIdentifier,
#	            SidebarSeparatorToolbarItemIdentifier,
#	            BackForwardToolbarIdentifier,
#	            NSToolbarFlexibleSpaceItem,
#	            InputFieldsToolbarIdentifier,
#	            NSToolbarFlexibleSpaceItem,
#	            ShareToolbarIdentifier,
#	            NewTabToolbarIdentifier,
#	            TabPickerToolbarIdentifier
#	        );
#	    };
#	    "ExtensionsToolbarConfiguration BrowserStandaloneTabBarToolbarIdentifier-v3.1" =     {
#	        OrderedToolbarItemIdentifiers =         (
#	            CombinedSidebarTabGroupToolbarIdentifier,
#	            SidebarSeparatorToolbarItemIdentifier,
#	            TabGroupPickerToolbarIdentifier,
#	            BackForwardToolbarIdentifier,
#	            NSToolbarFlexibleSpaceItem,
#	            InputFieldsToolbarIdentifier,
#	            NSToolbarFlexibleSpaceItem,
#	            ShareToolbarIdentifier,
#	            NewTabToolbarIdentifier,
#	            TabPickerToolbarIdentifier
#	        );
#	    };
#	    "ExtensionsToolbarConfiguration BrowserToolbarIdentifier-v4.6" =     {
#	        OrderedToolbarItemIdentifiers =         (
#	            CombinedSidebarTabGroupToolbarIdentifier,
#	            SidebarSeparatorToolbarItemIdentifier,
#	            BackForwardToolbarIdentifier,
#	            NSToolbarFlexibleSpaceItem,
#	            PrivacyReportToolbarIdentifier,
#	            InputFieldsToolbarIdentifier,
#	            NSToolbarFlexibleSpaceItem,
#	            ShareToolbarIdentifier,
#	            NewTabToolbarIdentifier,
#	            TabPickerToolbarIdentifier
#	        );
#	    };
#	    "ExtensionsToolbarConfiguration PrivateBrowsingBrowserStandaloneTabBarToolbarIdentifier-v1" =     {
#	        OrderedToolbarItemIdentifiers =         (
#	            CombinedSidebarTabGroupToolbarIdentifier,
#	            SidebarSeparatorToolbarItemIdentifier,
#	            BackForwardToolbarIdentifier,
#	            NSToolbarFlexibleSpaceItem,
#	            InputFieldsToolbarIdentifier,
#	            PrivacyReportToolbarIdentifier,
#	            NSToolbarFlexibleSpaceItem,
#	            ShareToolbarIdentifier,
#	            NewTabToolbarIdentifier,
#	            TabPickerToolbarIdentifier
#	        );
#	    };
#	    "ExtensionsToolbarConfiguration PrivateBrowsingBrowserStandaloneTabBarToolbarIdentifier-v2.1" =     {
#	        OrderedToolbarItemIdentifiers =         (
#	            CombinedSidebarTabGroupToolbarIdentifier,
#	            SidebarSeparatorToolbarItemIdentifier,
#	            BackForwardToolbarIdentifier,
#	            NSToolbarFlexibleSpaceItem,
#	            InputFieldsToolbarIdentifier,
#	            NSToolbarSpaceItem,
#	            PrivacyReportToolbarIdentifier,
#	            NSToolbarFlexibleSpaceItem,
#	            ShareToolbarIdentifier,
#	            NewTabToolbarIdentifier,
#	            TabPickerToolbarIdentifier
#	        );
#	    };
#	    "ExtensionsToolbarConfiguration PrivateBrowsingCompactTabBarBrowserToolbarIdentifier-v1" =     {
#	        OrderedToolbarItemIdentifiers =         (
#	            CombinedSidebarTabGroupToolbarIdentifier,
#	            SidebarSeparatorToolbarItemIdentifier,
#	            BackForwardToolbarIdentifier,
#	            NSToolbarFlexibleSpaceItem,
#	            PrivacyReportToolbarIdentifier,
#	            InputFieldsToolbarIdentifier,
#	            NSToolbarFlexibleSpaceItem,
#	            ShareToolbarIdentifier,
#	            NewTabToolbarIdentifier,
#	            TabPickerToolbarIdentifier
#	        );
#	    };
#	    FaviconDatabaseDidEraseLegacyDatabase = 1;
#	    FavoriteButtonDisplaySetting = 2;
#	    FindOnPageMatchesWordStartsOnly = 1;
#	    FrequentlyVisitedSitesCache =     (
#	    );
#	    HideHighlightsEmptyItemViewPreferenceKey = 1;
#	    HideStartPageFrecentsEmptyItemView = 1;
#	    HideStartPageSiriSuggestionsEmptyItemView = 1;
#	    HideSuggestionsEmptyItemView = 1;
#	    HomePage = "https://phoebe.bbspink.com/test/read.cgi/pinksns/1754974734/l50";
#	    "IIO_LaunchInfo" = "0.06210494041442871";
#	    LastApplicationCacheMessageTraceTime = "786812252.998397";
#	    LastCloudHistoryConfigurationUpdateTime = "2026-07-04 11:28:37 +0000";
#	    LastExtensionSelectedInPreferences = "2D7B908E-9CD0-47CA-BD61-9C569B757FB7";
#	    LastOSVersionSafariWasLaunchedOn = "26.5.1";
#	    LastOpenedSubPaneInWebsitesPrefPane = ReaderPreference;
#	    LastSandboxFileExtensionMaintenanceDate = "2026-07-04 08:22:15 +0000";
#	    LastSharedLinksMessageTraceTime = "804799190.233632";
#	    LocalFileRestrictionsEnabled = 1;
#	    NSNavPanelExpandedSizeForOpenMode = "{800, 448}";
#	    NSOSPLastRootDirectory = {length = 780, bytes = 0x626f6f6b 0c030000 00000410 30000000 ... ac010000 00000000 };
#	    "NSOutlineView Items BookmarksSidebarAutosaveInformation" =     (
#	        "4CE32160-94D3-4285-998B-9C80AE3CC00B",
#	        "1EF18512-EAB0-4657-B05E-186908B19989",
#	        "7D8440BF-D188-4201-8D85-1236B7DA3FE1"
#	    );
#	    NSPreferencesContentSize = "{857, 421}";
#	    NSPreferencesSelectedIndex = 0;
#	    "NSToolbar Configuration BrowserStandaloneTabBarToolbarIdentifier" =     {
#	        "TB Display Mode" = 2;
#	        "TB Icon Size Mode" = 1;
#	        "TB Is Shown" = 1;
#	        "TB Size Mode" = 1;
#	    };
#	    "NSToolbar Configuration BrowserStandaloneTabBarToolbarIdentifier-v2" =     {
#	        "TB Display Mode" = 2;
#	        "TB Icon Size Mode" = 1;
#	        "TB Is Shown" = 1;
#	        "TB Size Mode" = 1;
#	    };
#	    "NSToolbar Configuration BrowserStandaloneTabBarToolbarIdentifier-v3.1" =     {
#	        "TB Display Mode" = 2;
#	        "TB Icon Size Mode" = 1;
#	        "TB Is Shown" = 1;
#	        "TB Size Mode" = 1;
#	    };
#	    "NSToolbar Configuration NSPreferences" =     {
#	        "TB Display Mode" = 1;
#	        "TB Icon Size Mode" = 1;
#	        "TB Is Shown" = 1;
#	        "TB Size Mode" = 1;
#	    };
#	    "NSToolbar Configuration PrivateBrowsingBrowserStandaloneTabBarToolbarIdentifier-v1" =     {
#	        "TB Display Mode" = 2;
#	        "TB Icon Size Mode" = 1;
#	        "TB Is Shown" = 1;
#	        "TB Size Mode" = 1;
#	    };
#	    "NSToolbar Configuration PrivateBrowsingBrowserStandaloneTabBarToolbarIdentifier-v2.1" =     {
#	        "TB Display Mode" = 2;
#	        "TB Icon Size Mode" = 1;
#	        "TB Is Shown" = 1;
#	        "TB Size Mode" = 1;
#	    };
#	    "NSWindow Frame BrowserWindowFrame" = "22 90 1276 838 0 0 1512 949 ";
#	    "NSWindow Frame NSNavPanelAutosaveName" = "356 390 800 448 0 0 1512 944 ";
#	    "NSWindow Frame NSSpellCheckerSpellingPanel" = "414 375 431 289 0 0 1512 948 ";
#	    "NSWindow Frame NSSpellCheckerSubstitutionsPanel2" = "692 397 400 150 0 0 1512 949 ";
#	    "NSWindow Frame NewBookmarksSheet" = "549 410 462 227 0 0 1512 949 ";
#	    "NSWindow Frame Preferences" = "14 487 857 453 0 0 1512 949 ";
#	    "NSWindow Frame PrivacyReportWindow" = "67 17 656 838 0 0 1512 944 ";
#	    "NSWindow Frame WBCookiesAndOtherWebsiteData" = "129 432 625 452 0 0 1512 949 ";
#	    NewBookmarksLocationUUID = "4CE32160-94D3-4285-998B-9C80AE3CC00B";
#	    NewTabBehavior = 0;
#	    NewTabPageLastModified = "2023-05-21 02:39:20 +0000";
#	    NewWindowBehavior = 0;
#	    NewestLaunchedSafariVersion = "624.2.5.11.4";
#	    OneStepBookmarkingLastDestinationUUID = "Reading List";
#	    OpenNewTabsInFront = 0;
#	    OpenPrivateWindowWhenNotRestoringSessionAtLaunch = 0;
#	    OpenWindows =     (
#	    );
#	    PreferencesModulesMinimumWidths =     {
#	        CFBundleVersion = "21624.2.5.11.4";
#	        DeveloperMenuVisibility = 0;
#	        Locale = "ja_JP";
#	        MinimumWidths =         {
#	            AdvancedPreferences = 857;
#	            AutoFillPreferences = 857;
#	            ExtensionsPreferences = 857;
#	            GeneralPreferences = 857;
#	            PasswordsPreferences = 857;
#	            PrivacyPreferences = 857;
#	            ProfilesPreferences = 857;
#	            SearchPreferences = 857;
#	            SecurityPreferences = 857;
#	            TabsPreferences = 857;
#	            WebsitesPreferences = 857;
#	        };
#	    };
#	    PrivacyReportStartPageNumberOfTrackers =     {
#	    };
#	    PrivateBrowsingExplanationState = 1;
#	    PrivateBrowsingRequiresAuthentication = 0;
#	    PrivateSearchEngineUsesNormalSearchEngineToggle = 1;
#	    ReaderConfiguration =     {
#	        fontFamilyNameForLanguageTag =         {
#	            ja = "Hiragino Maru Gothic ProN";
#	        };
#	        fontSizeIndex = 3;
#	        version = 5;
#	    };
#	    ReaderOrTranslationLastActivated = "2026-07-02 07:10:57 +0000";
#	    RecentWebSearches =     (
#	    );
#	    SafariProfilesLastActiveProfileUUIDString = DefaultProfile;
#	    SafariVersionForExperimentalFeatures = "26.5";
#	    SearchProviderIdentifierMigratedToSystemPreference = 1;
#	    "ShowFavoritesBar-v2" = 0;
#	    ShowFullURLInSmartSearchField = 1;
#	    ShowOverlayStatusBar = 0;
#	    ShowRecentlyClosedTabsPreferenceKey = 0;
#	    ShowSidebarInNewWindows = 0;
#	    ShowSidebarInTopSites = 0;
#	    ShowTabGroupFavoritesPreferenceKey = 0;
#	    SidebarBookmarksHierarchyViewPreference = 0;
#	    SidebarItemExpansionStateLibraryItemHeaderTypeSaved = 1;
#	    SidebarSplitViewDividerPosition = 240;
#	    SidebarViewModeIdentifierV2 = 2;
#	    SkipLoadingEnabledAppExtensionsAtLaunch = 1;
#	    SkipLoadingEnabledContentBlockersAtLaunch = 1;
#	    SkipLoadingEnabledWebExtensionsAtLaunch = 1;
#	    StartPageSectionOrdering =     (
#	        tabGroupHeadingIdentifier,
#	        tabGroupFavoritesItemIdentifier,
#	        separatorSectionIdentifier,
#	        startPageHeadingIdentifier,
#	        favoritesItemIdentifier,
#	        frequentlyVisitedItemIdentifier,
#	        highlightsItemIdentifier,
#	        privacyReportIdentifier,
#	        exploreItemIdentifier,
#	        readingListItemIdentifier,
#	        recentlyClosedTabsInTabGroupItemIdentifier,
#	        cloudTabsItemIdentifier
#	    );
#	    StartPageSections = {length = 893, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000002b5 };
#	    SuccessfulLaunchTimestamp = "802495820.265795";
#	    UniversalSearchFeatureNotificationHasBeenDisplayed = 1;
#	    UserAgentQuirksConfigurationUpdateDate = "2026-07-05 03:40:41 +0000";
#	    UserStyleSheetEnabled = 0;
#	    WBSCloudKitStartPageSectionOrder =     (
#	        favoritesItemIdentifier,
#	        frequentlyVisitedItemIdentifier,
#	        highlightsItemIdentifier,
#	        privacyReportIdentifier,
#	        exploreItemIdentifier,
#	        readingListItemIdentifier,
#	        cloudTabsItemIdentifier
#	    );
#	    WBSDateOfLastPruningOfInactiveCloudExtensionDevices = "2026-07-04 08:22:32 +0000";
#	    WBSDateOfLastSaveOfCurrentCloudExtensionDevice = "2026-07-04 08:22:26 +0000";
#	    WBSOfflineSearchDisablementKey = "2026-07-05 01:44:22 +0000";
#	    WBSOfflineSearchSuggestionsModelGoogleWasDefaultSearchEngineKey = 1;
#	    WBSOfflineSearchSuggestionsModelLastUsedLocaleIdentifierKey = "ja_JP";
#	    WBSParsecABGroupIdentifier = 9;
#	    WBSParsecABGroupIdentifierGenerationDate = "2023-11-28 14:00:56 +0000";
#	    WBSPasswordWarningTopFraudTargetsLastUpdate = "2023-12-19 23:11:35 +0000";
#	    WBSPerSiteSettingSyncInitialSyncCompletedKey = 1;
#	    WBSPeriodicSyncSuccessesCount = 1;
#	    WBSPrivacyProxyAvailabilityAccountType = 1;
#	    WBSPrivacyProxyAvailabilityActiveOnDefaultNetwork = 0;
#	    WBSPrivacyProxyAvailabilityServiceStatus = 0;
#	    WBSPrivacyProxyAvailabilitySubscriberTier = 0;
#	    WBSPrivacyProxyAvailabilitySubscriberTierAvailableInUserCountry = 0;
#	    WBSPrivacyProxyAvailabilitySubscriberTierUnavailableInUserCountry = 0;
#	    WBSPrivacyProxyAvailabilityTraffic = 134085868;
#	    WBSRemoteAutoFillQuirksLastUpdateTime = "2026-07-05 05:44:22 +0000";
#	    WBSTranslationConsentedToFirstTimeAlertSettingsKey = 1;
#	    "WebKitPreferences.allowsPictureInPictureMediaPlayback" = 1;
#	    "WebKitPreferences.applePayCapabilityDisclosureAllowed" = 0;
#	    "WebKitPreferences.applePayEnabled" = 1;
#	    "WebKitPreferences.hiddenPageDOMTimerThrottlingAutoIncreases" = 1;
#	    "WebKitPreferences.invisibleMediaAutoplayNotPermitted" = 1;
#	    "WebKitPreferences.javaScriptCanOpenWindowsAutomatically" = 1;
#	    "WebKitPreferences.needsStorageAccessFromFileURLsQuirk" = 0;
#	    "WebKitPreferences.pushAPIEnabled" = 1;
#	    "WebKitPreferences.shouldAllowUserInstalledFonts" = 0;
#	    "WebKitPreferences.shouldSuppressKeyboardInputDuringProvisionalNavigation" = 1;
#	    "WebKitPreferences.usesPageCache" = 1;
#	    WebKitRespectStandardStyleKeyEquivalents = 1;
#	    WebsiteNameProviderLastUpdateTime = "2026-07-05 05:44:22 +0000";
#	    accountTypesToSkipForSetup =     (
#	        "com.apple.account.Google"
#	    );
#	    "com.apple.MobileAsset.PhishingImageClassifier2.UpdateDate" = "2024-05-02 02:01:36 +0000";
#	    "com.apple.MobileAsset.SafariBackgroundImage.UpdateDate" = "2026-07-04 08:22:53 +0000";
#	    "com.apple.WebPrivacy.ResourceMonitorURLsVersion" = "qrsAAAGXnXBrwGxMO6s=";
#	    "com.apple.WebPrivacy.TrackingResourceRequestContentBlockerVersion" = "qrsAAAGSKksiIAhvTDg=";
#	    customizationSyncServerToken = {length = 293, bytes = 0x62706c69 73743030 d4010203 04050607 ... 00000000 000000ed };
#	    lastPasswordWarningManagerUpdate = "2026-07-05 06:03:39 +0000";
#	    lastPasswordWarningManagerUpdateHasNewWarnings = 0;
#	    lastPasswordWarningManagerUpdateHashes =     (
#	    );
#	    settingsSyncAccountDSIDHash = {length = 20, bytes = 0x678e9012346212ce60dfcdc012b9a2d905a4aec7};
#	    settingsSyncAccountHash = {length = 20, bytes = 0xb32dd1f012a5cb74e487a0d8b1d012345cabeffe};
#	}
#	$
#```
