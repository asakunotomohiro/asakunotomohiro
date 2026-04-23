package perlStudyguiPrimaLists;
$VERSION = "0.001";
use v5.24;
#use utf8;	←☆sayなどで、通常の文字列を扱えなくなってしまう。
#use Prima qw(Application MsgBox);
use Prima qw(Application);
use Prima::Lists;
use Encode qw(decode);


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "Perl/Prima開発でのアイテムリストウィジェット";

sub asakunoGUIlists() {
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

	my $listBox = $window -> insert( ListBox =>
			items       => [qw(First Second Third)],
			focusedItem => 2,
			onClick     => sub {
								# 以下のメッセージを出すには、ダブルクリックが必須。
								print $_[0]-> get_items( $_[0]-> focusedItem), " is selected\n";
							},
		);

	Prima->run;
	say "終了。";
}
&asakunoGUIlists(@ARGV);


say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
