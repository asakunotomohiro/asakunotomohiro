package perlStudyguiTk;
$VERSION = "0.004";
use v5.24;
#use utf8;	←☆sayなどで、通常の文字列を扱えなくなってしまう。
use Tk;
#use Encode;
use Encode qw(decode);


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );	# なぜにデコードが必要ない？

say "Perl/TK開発でのウィジェットについて(Pack利用)";

sub asakunoGUIWidget() {
	my $mw = MainWindow->new;
	$mw->title(decode('utf8', "メニューウィジェット(usePack)"));
	my $textButton = decode('utf8', $asakuno[0]);
	$asakuno = decode('utf8', $asakuno);
	my $tomohiro = decode('utf8', '空');

	# 以下、ウィジェット生成。
		# 終了ボタン。
	my $button = $mw->Button(
				-textvariable => \$textButton,
				-command => sub { exit },
			)->pack();

	# 言わずもがなのメニューウィジェット(今回の本命)。
		# メニュー。
	my $menu = $mw->Menu();				# 必須処理。
	$mw->configure(-menu => $menu,);	# 必須処理。
		# メニューバの一覧。
	$menu->add('cascade',	# カスケードとは、プルダウンメニューのエントリ定義。
				-label => decode('utf8', 'ファイル'),
			);
	$menu->add('cascade',	# カスケードとは、プルダウンメニューのエントリ定義。
				-label => decode('utf8', '編集'),
			);
		# 各メニューバ一覧の各項目に、さらに項目追加。
	my $menuItem_File = $menu->Menu();
	$menu->entryconfigure(decode('utf8', 'ファイル'),	#	←☆ここのファイル文言は上記のmenu->addと同名にする必要がある。
							-menu => $menuItem_File,
						);
	$menuItem_File->add('command',
							-label => decode('utf8', '開く'),
							-command => makeCommand('開く'),
						);
	$menuItem_File->add('separator');
	$menuItem_File->add('cascade',
							-label => decode('utf8', '印刷...'),
							-command => makeCommand('印刷...'),
						);
	$menuItem_File->add('separator');
	$menuItem_File->add('command',
							-label => decode('utf8', '終了'),
							-command => sub { exit; },
						);

	# カスケード
	my $cas = $menuItem_File->Menu();
	$menuItem_File->entryconfigure(decode('utf8', '印刷...'),
									-menu => $cas,
								);
	$cas->add('command',
						-label => decode('utf8', '設定'),
						-command => makeCommand('設定'),
				);
	$cas->add('command',
						-label => decode('utf8', '印刷'),
						-command => makeCommand('印刷'),
				);

		# 各メニューバ一覧の各項目に、さらに項目追加。
	my $menuItem_Edit = $menu->Menu();
	$menu->entryconfigure(decode('utf8', '編集'),	#	←☆ここのファイル文言は上記のmenu->addと同名にする必要がある。
							-menu => $menuItem_Edit,
						);
	$menuItem_Edit->add('command',
							-label => decode('utf8', '戻る'),
							-command => makeCommand('戻る'),
						);
	$menuItem_Edit->add('command',
							-label => decode('utf8', '進む'),
							-command => makeCommand('進む'),
						);
	$menuItem_Edit->add('separator');
	$menuItem_Edit->add('command',
							-label => decode('utf8', '終了'),
							-command => sub { exit; },
						);

		# 上記リスト選択により、ここのラベルに表示する。
#		$tomohiro = decode('utf8', $tomohiro);
	my $label = $mw->Label(
			#-textvariable => \decode('utf8', $tomohiro),	←☆このやり方では駄目だった。
			-textvariable => \$tomohiro,
			-justify => 'left',	# 文字列を左揃え。	←☆中央配置になってしまう。
		)->pack(
				-fill => 'both',	# x,y方向に広げる。
			);

	MainLoop;
	say "終了。";	# exit終了になるため、出力されない。

	sub makeCommand {
		my ($str) = @_;
#文字化け。		$tomohiro = decode('utf8', $str);
#		$tomohiro = decode('utf8', $str);
		return sub {
			print "${str}選択。\n";
#			print "${tomohiro}選択。\n";
			$tomohiro = decode('utf8', $str);
#			$tomohiro = "${str}";
		};
	}

}
&asakunoGUIWidget(@ARGV);


say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
