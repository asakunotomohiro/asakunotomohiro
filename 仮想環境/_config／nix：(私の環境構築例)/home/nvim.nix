{ pkgs, ... }:
# nvimインストール後
#	sudo xattr -rd com.apple.quarantine /Applications/goneovim.app
# を実行すること。

{
	programs.neovim = {
		enable = true;
		defaultEditor = false;
	};
}
