# 入力ソース。
#	command+Spaceの組み合わせで入力言語を切り替える(日本語<-->英語)。
#	※当シェルファイルを実行後、端末再起動必須。
#		262144	Control
#		524288	Option
#		1048576	Command
#		131072	Shift

#	============================================================================
#		このファイルは、実行しても反映しない(OSの問題があるため、解決策はない)。
#	============================================================================
defaults write com.apple.symbolichotkeys AppleSymbolicHotKeys -dict-add 60 '{
	enabled = 1;
	value = {
		parameters = (32, 49, 1048576);
		type = standard;
	};
}'
defaults write com.apple.symbolichotkeys AppleSymbolicHotKeys -dict-add 61 '{
	enabled = 1;
	value = {
		parameters = (32, 49, 1179648);
		type = standard;
	};
}'
defaults write com.apple.symbolichotkeys AppleSymbolicHotKeys -dict-add 64 '{
	enabled = 1;
	value = {
		parameters = (32, 49, 1572864);
		type = standard;
	};
}'
defaults write com.apple.symbolichotkeys AppleSymbolicHotKeys -dict-add 65 '{
	enabled = 1;
	value = {
		parameters = (32, 49, 1703936);
		type = standard;
	};
}'

	# 以下、上記設定更新。
killall cfprefsd
killall Dock
killall SystemUIServer
