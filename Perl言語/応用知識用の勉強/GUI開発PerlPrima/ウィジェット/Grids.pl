package perlStudyguiPrimaGrids;
$VERSION = "0.001";
use v5.24;
#use utf8;	←☆sayなどで、通常の文字列を扱えなくなってしまう。
#use Prima qw(Application MsgBox);
use Prima qw(Application);
use Prima::Grids;
use Encode qw(decode);


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "Perl/Prima開発でのグリッドウィジェット";

sub asakunoGUIgrids() {
	my $window = Prima::MainWindow->new(
		text => decode('utf8', 'タイトル'),
		font => {	# 効果をなさず、日本語が文字化けする。
#botu			name => 'Arial Unicode MS',
			name => 'fonts-vlgothic',
			size => 14,
		},
		size => [550, 250,],	# 横, 縦
	);

	my $grids = $window->insert( Grid =>
		cells	=> [
				[qw(1.First 1.Second 1.Third)],
				[qw(2.First 2.Second 2.Third)],
				[qw(3.First 3.Second 3.Third)],
			],
		onClick	=> sub {
				print $_[0] -> get_cell_text( $_[0] -> focusedCell), " is selected\n";	# ダブルクリックが必須。
			},
		size => [350, 150,],	# 横, 縦
	);

	Prima->run;
	say "終了。";
}
&asakunoGUIgrids(@ARGV);


say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
