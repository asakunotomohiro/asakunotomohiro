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
	$mw->title(decode('utf8', "キャンバスからアイテム削除(usePack)"));
	my $textButton = decode('utf8', $asakuno[0]);

	# 以下、ウィジェット生成。
		# 終了ボタン。
	my $button = $mw->Button(
				-textvariable => \$textButton,
				-command => sub { exit },
			)->pack();

		# 言わずもがなのエントリウィジェット(今回の本命)。
	my $canvas = $mw->Canvas(
			)->pack(
				);
	my $ovalId = $canvas->createOval(
			# 楕円
				10, 20, 170, 190,
				-outline => 'blue'
			);
	my $rectangleId = $canvas->createRectangle(
			# 矩形
				80, 40, 110, 100,
				-width => 10,	# 10の太さの線。
				-fill => 'red',	# 赤色で塗りつぶし。
			);

	$canvas->delete( $ovalId );	# 楕円図形を削除。
	MainLoop;
	say "終了。";	# exit終了になるため、出力されない。
}
&asakunoGUIWidget(@ARGV);


say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
