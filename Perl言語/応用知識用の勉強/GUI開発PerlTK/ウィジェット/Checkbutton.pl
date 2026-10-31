package perlStudyguiTk;
$VERSION = "0.003";
use v5.24;
#use utf8;	←☆sayなどで、通常の文字列を扱えなくなってしまう。
use Tk;
#use Encode;
use Encode qw(decode);


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "Perl/TK開発でのウィジェットについて(Pack利用)";

sub asakunoGUIWidget() {
	my $mw = MainWindow->new;
	$mw->title(decode('utf8', "基本ボタン(usePack)"));
	my $textButton = decode('utf8', $asakuno[0]);

	# 以下、ウィジェット生成。
	my $button = $mw->Button(
				#-textvariable => \decode('utf8', $asakuno[0]),
				-textvariable => \$textButton,
				-command => sub { exit },
			)->pack(
				);
	my $check = $mw->Checkbutton(
				-text => decode('utf8', $asakuno[1]),	# チェック欄への文字列記載処理。
				-command => sub { $asakuno[0] = "チェック欄クリック" },	# 左クリック時に呼び出す関数ポインタ設定(無名関数)
			)->pack(
				);
	MainLoop;
	say "終了。";	# 出力されない(exit終了のため)。
}
&asakunoGUIWidget(@ARGV);


say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
