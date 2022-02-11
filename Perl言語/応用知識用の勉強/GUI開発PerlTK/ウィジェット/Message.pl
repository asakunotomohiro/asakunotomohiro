package perlStudyguiTk;
$VERSION = "0.003";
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
	$mw->title(decode('utf8', "メッセージ(usePack)"));
	my $textButton = decode('utf8', $asakuno[0]);

	# 以下、ウィジェット生成。
		# 終了ボタン。
	my $button = $mw->Button(
				-textvariable => \$textButton,
				-command => sub { exit },
			)->pack();

		# 言わずもがなのエントリウィジェット(今回の本命)。
	my $message = $mw->Message(
				-text => &asakuno,
			)->pack(
				);

	MainLoop;
	say "終了。";	# exit終了になるため、出力されない。
}
&asakunoGUIWidget(@ARGV);

sub asakuno() {
	my $asakuno = "-" x 30;
	$asakuno .= "\nメッセージテスト\n";
	$asakuno .= "追加したいと思っているメッセージを大量に用意し、
	大量に追加し(次行空行)、

	大量に表示できる。
	それがメッセージウィジェットの魅力だ。
	ラベルウィジェットとは違うのだよ。";	# 当たり前のように先頭のTab記号まで反映されている。
	$asakuno .= "\n";
	$asakuno .= "-" x 30;
	return decode('utf8', $asakuno);
}

say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
