package perlStudyguiPrimaOutlines;
$VERSION = "0.001";
use v5.24;
#use utf8;	←☆sayなどで、通常の文字列を扱えなくなってしまう。
#use Prima qw(Application MsgBox);
use Prima qw(Application);
use Prima::Outlines;
use Encode qw(decode);


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "Perl/Prima開発でのツリービューウィジェット";

sub asakunoGUIoutlines() {
	my $window = Prima::MainWindow->new(
		text => decode('utf8', 'タイトル'),
		font => {
#botu			name => 'Arial Unicode MS',
			name => 'fonts-vlgothic',
			size => 14,
		},
#		size => [650, 850,],	# 横, 縦
#		size => [250, 100,],	# 横, 縦
		size => [450, 250,],	# 横, 縦
	);

	my $stringOutline = $window -> insert('Prima::StringOutline',
			items => [
					[ 'Simple item' ],
					[ decode('utf8', '日本語ツリー'), [['#ワン'], [decode('utf8', '#ツー')],['#スリー'],],],
					[ 'Embedded items', [['#1'], ['#2'],],],
				],
			size => [300, 200,],	# 横, 縦
		);
#	$stringOutline -> expand_all;
#err	$window -> $stringOutline -> expand_all;
#err	$window -> expand_all;
#err	$stringOutline -> pack(-ipadx => '1m');
	$stringOutline -> pack(-ipadx => '1');

	Prima->run;
	say "終了。";
}
&asakunoGUIoutlines(@ARGV);


say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
