package perlStudyguiPrimaScrollBar;
$VERSION = "0.001";
use v5.24;
#use utf8;	←☆sayなどで、通常の文字列を扱えなくなってしまう。
#use Prima qw(Application MsgBox);
use Prima qw(Application Calendar);
use Prima::ScrollBar;
use Encode qw(decode);


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "Perl/Prima開発でのスクロールバー(実装が面倒くさいので利用を諦めた)";

sub asakunoGUIscrollBar() {
	my $window = Prima::MainWindow->new(
		text => decode('utf8', 'タイトル(実装が面倒くさいので利用を諦めた)'),
		font => {
#botu			name => 'Arial Unicode MS',
			name => 'fonts-vlgothic',
			size => 14,
		},
#		size => [650, 850,],	# 横, 縦
#		size => [250, 100,],	# 横, 縦
		size => [450, 250,],	# 横, 縦
	);

	my $scrollBar = $window -> insert( ScrollBar =>
			pack => {
					fill => 'both',
					expand => 1,
				},
#			width => 280,
#			left => 10,
#			bottom => 50,
			onChange => sub {
					$window -> text( $_[0] -> value);
				},
		);

	my $cal = $scrollBar -> insert( 'Prima::Calendar',
			origin => [0, 0],
#			useLocale => 1,	# 日本語フォントのインストール必須(fonts-vlgothic)。
			size      => [ 150, 150 ],
#			onChange  => sub {
#					print $_[0] -> date_as_string, "\n";
#				},
		);
#	$cal -> set( font => {
#					name => 'Fixed',
#					size => 12,
#				},
#			);
#	$cal -> date_from_time( localtime );
#	$cal -> month(5);

	# カレンダの現在の幅と高さを取得する
	my ( $calWidth, $calHeight ) = $cal -> size;

	# カレンダの大きさに合わせてスクロール範囲を自動調整する
#	$scrollBar -> deltas( 400, 400 );


	Prima->run;
	say "終了。";
}
&asakunoGUIscrollBar(@ARGV);


say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
