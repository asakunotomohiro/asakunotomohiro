package perlStudyguiPrimaExtLists;
$VERSION = "0.001";
use v5.24;
#use utf8;	←☆sayなどで、通常の文字列を扱えなくなってしまう。
#use Prima qw(Application MsgBox);
use Prima qw(Application);
use Prima::ExtLists;
#use Encode;
use Encode qw(decode);


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "Perl/Prima開発でのチェックボックスリスト";

sub asakunoGUIextLists() {
	my $window = Prima::MainWindow->new(
		text => decode('utf8', 'タイトル'),
		font => {	# 効果をなさず、日本語が文字化けする。
#botu			name => 'Arial Unicode MS',
			name => 'fonts-vlgothic',
			size => 14,
		},
		size => [550, 350,],	# 横, 縦
	);

	my $vec = '';
	vec($vec, 0, 1) = 1;	# 1にチェックあり。
	vec($vec, 1, 1) = 1;	# 2にチェックあり。
	vec($vec, 5, 1) = 1;	# 6にチェックあり。
	my $extLists = $window->insert( CheckList =>	# ExtLists.pmファイルに存在するクラス。
		size   => [400, 250,],	# 横, 縦
		items  => [1..10,],
		vector => $vec,
	);

	Prima->run;
	say "終了。";
}
&asakunoGUIextLists(@ARGV);


say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
