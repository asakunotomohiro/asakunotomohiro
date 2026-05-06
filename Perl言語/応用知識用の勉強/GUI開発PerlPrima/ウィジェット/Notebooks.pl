package perlStudyguiPrimaNotebooks;
$VERSION = "0.001";
use v5.24;
#use utf8;	←☆sayなどで、通常の文字列を扱えなくなってしまう。
#use Prima qw(Application MsgBox);
use Prima qw(Application Buttons);
use Prima::Notebooks;
use Encode qw(decode);


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "Perl/Prima開発でのノートブックウィジェット";

sub asakunoGUInotebooks() {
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

#err	my $mdi = $window -> insert(MDI);
	my $tabbedNotebook = $window -> insert('Prima::TabbedNotebook',
			tabs => [ 'First page', 'Second page', 'Second page', ],
			size => [ 300, 200 ],
		);
	$tabbedNotebook -> pack(-ipadx => '1m');
	$tabbedNotebook -> insert_to_page( 1,
			[ 'Prima::Button', bottom => 10  ],
			[ 'Prima::Button', bottom => 150 ],
		);
	$tabbedNotebook -> insert_to_page( 2,
			'Prima::Button',
		);
	$tabbedNotebook -> Notebook -> backColor( cl::Green );

	Prima->run;
	say "終了。";
}
&asakunoGUInotebooks(@ARGV);


say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
