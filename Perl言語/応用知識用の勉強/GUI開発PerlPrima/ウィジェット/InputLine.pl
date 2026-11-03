package perlStudyguiPrimaInputLine;
$VERSION = "0.001";
use v5.24;
#use utf8;	←☆sayなどで、通常の文字列を扱えなくなってしまう。
#use Prima qw(Application MsgBox);
use Prima qw(Application);
use Prima::InputLine;
use Encode qw(decode);


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "Perl/Prima開発での入力行ウィジェット";

sub asakunoGUIinputLine() {
	my $window = Prima::MainWindow->new(
		text => decode('utf8', 'タイトル'),
		font => {
#botu			name => 'Arial Unicode MS',
			name => 'fonts-vlgothic',
			size => 14,
		},
#		size => [650, 850,],	# 横, 縦
		size => [250, 100,],	# 横, 縦
	);

#err	my $inputLine = $window -> insert( text =>
#err	my $inputLine = $window -> insert( InputLine =>
	my $inputLine = $window -> insert( InputLine =>
			text => decode('utf8', $asakuno),
		);

	Prima->run;
	say "終了。";
}
&asakunoGUIinputLine(@ARGV);


say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
