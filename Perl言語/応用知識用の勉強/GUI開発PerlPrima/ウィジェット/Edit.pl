package perlStudyguiPrimaEdit;
$VERSION = "0.001";
use v5.24;
#use utf8;	←☆sayなどで、通常の文字列を扱えなくなってしまう。
#use Prima qw(Application MsgBox);
use Prima qw(Application);
use Prima::Edit;
#use Encode;
use Encode qw(decode);


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "Perl/Prima開発での標準テキストエディタ";

sub asakunoGUIedit() {
	my $window = Prima::MainWindow->new(
		text => decode('utf8', 'タイトル'),
		font => {	# 効果をなさず、日本語が文字化けする。
#botu			name => 'Arial Unicode MS',
			name => 'fonts-vlgothic',
			size => 14,
		},
		size => [550, 350,],	# 横, 縦
	);

	my $edit = $window->insert( Edit =>
		size         => [400, 250,],	# 横, 縦
		text         => 'Hello $world',
		syntaxHilite => 1,
	);

	Prima->run;
	say "終了。";
}
&asakunoGUIedit(@ARGV);


say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
