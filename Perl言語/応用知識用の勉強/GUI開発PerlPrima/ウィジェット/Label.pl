package perlStudyguiPrimaLabel;
$VERSION = "0.001";
use v5.24;
#use utf8;	←☆sayなどで、通常の文字列を扱えなくなってしまう。
#use Prima qw(Application MsgBox);
use Prima qw(Application);
use Prima::Label;
use Encode qw(decode);


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "Perl/Prima開発での静的テキスト(ラベル)ウィジェット";

sub asakunoGUIlabel() {
	my $window = Prima::MainWindow->new(
		text => decode('utf8', 'タイトル'),
		font => {
#botu			name => 'Arial Unicode MS',
			name => 'fonts-vlgothic',
			size => 14,
		},
#		size => [650, 850,],	# 横, 縦
#		size => [250, 100,],	# 横, 縦
	);

	my $outText = '~name->' . decode('utf8', $asakuno);
	my $inputLine = $window -> insert( Label =>
			text => $outText,
		);

	Prima->run;
	say "終了。";
}
&asakunoGUIlabel(@ARGV);


say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
