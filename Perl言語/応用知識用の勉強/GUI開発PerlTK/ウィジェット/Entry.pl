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
	$mw->title(decode('utf8', "エントリ(usePack)"));
	my $textButton = decode('utf8', $asakuno[0]);
	my $tomohiro = '空';

	# 以下、ウィジェット生成。
		# 終了ボタン。
	my $button = $mw->Button(
				-textvariable => \$textButton,
				-command => sub { exit },
			)->pack();

		# 言わずもがなのエントリウィジェット(今回の本命)。
	$asakuno = '';
	my $entry = $mw->Entry(
				-textvariable => \$asakuno,
			)->pack(
				);

		# このボタン押下により、エントリへの記入文字列を下記のラベルに書き出す。
	$mw->Button(
				-text => 'Ok',
				-command => sub {
							say $asakuno;
							$tomohiro = $asakuno;
						},
			)->pack(
				);

		# 上記Okボタン押下により、ここのラベルに表示する。
		$tomohiro = decode('utf8', $tomohiro);
	my $label = $mw->Label(
			#-textvariable => \decode('utf8', $tomohiro),	←☆このやり方では駄目だった。
			-textvariable => \$tomohiro,
			-justify => 'left',	# 文字列を左揃え。	←☆中央配置になってしまう。
		)->pack(
				-fill => 'both',	# x,y方向に広げる。
			);

	MainLoop;
	say "終了。";	# exit終了になるため、出力されない。
}
&asakunoGUIWidget(@ARGV);


say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
