package perlStudyguiTk;
$VERSION = "0.003";
use v5.24;
#use utf8;	←☆sayなどで、通常の文字列を扱えなくなってしまう。
use Tk;
use Encode qw(decode);
require Tk::NoteBook;


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "Perl/TK開発でのウィジェットについて(Pack利用)";

sub asakunoGUIWidget() {
	my $mw = MainWindow->new;
	$mw->title(decode('utf8', "ノートブック(usePack)"));
	$asakuno = decode('utf8', $asakuno);
	my $textButton = decode('utf8', $asakuno[0]);

	# 以下、ウィジェット生成。
	$mw->Button(
			-textvariable => \$asakuno,
			-command => sub { exit },	# 終了ボタン。
		)->pack(
			);
	my $note = $mw->NoteBook(
			#-dynamicgeometry => 'true',
			-ipadx => 10,
			-ipady => 10,
		)->pack(
				-expand => 1,		# 空き領域まで広げる。
				-fill => 'both',	# x,y方向に広げる。
			);
	my $tomohiro1 = $note->add(
			$asakuno[0],
			-label => $asakuno,	# タブに表示する名前。
		);
	$tomohiro1->Label(
			-text => decode('utf8', 'ここへの記載がタブ内に追加するラベルの本体文字列になる。'),
		)->pack(
			);
	my $tomohiro2 = $note->add(
			$asakuno[1],
			-label => decode('utf8', $asakuno[1]),	# タブに表示する名前。
		);
	$tomohiro2->Button(
			-text => decode('utf8', 'ここへの記載がタブ内に追加するボタンの本体文字列になる。'),
		)->pack(
			);
	$tomohiro2->Label(
			-text => decode('utf8', 'ここへの記載がタブ内に追加するラベルの本体文字列になる。'),
		)->pack(
			);

	MainLoop;
	say "終了。";	# exit終了になるため、出力されない。
}
&asakunoGUIWidget(@ARGV);

say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
