package perlStudyguiPrimaScrollWidget;
$VERSION = "0.001";
use v5.24;
#use utf8;	←☆sayなどで、通常の文字列を扱えなくなってしまう。
#use Prima qw(Application MsgBox);
use Prima qw(Application Calendar);
use Prima::Widget::ScrollWidget;
#err	use Prima::ScrollWidget;
use Encode qw(decode);


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "Perl/Prima開発でのスクロールウィジェット";

sub asakunoGUIscrollWidget() {
	my $CAL_W = 300;
	my $CAL_H = 250;
	my $window = Prima::MainWindow->new(
#	my $window = Prima::MainWindow->create(
		text => decode('utf8', 'タイトル'),
		font => {
#botu			name => 'Arial Unicode MS',
			name => 'fonts-vlgothic',
			size => 14,
		},
#		size => [650, 850,],	# 横, 縦
		size => [250, 100,],	# 横, 縦
#		size => [450, 250,],	# 横, 縦
	);

	my $scrollWidget = $window -> insert( 'Prima::Widget::ScrollWidget' =>
#			pack => {
#					fill => 'both',
#					expand => 1,
#				},
##			width => 280,
##			left => 10,
##			bottom => 50,
			onChange => sub {
					$window -> text( $_[0] -> value);
				},
#err			'Prima::ScrollWidget',
			origin => [0, 0],
			size   => [$window->size],
			# ドキュメントの「本来の大きさ」を指定
			limitX => $CAL_W,
			limitY => $CAL_H,
			# ウィンドウサイズに連動して自動リサイズ
			growMode => gm::Client,
		);

	my $cal = $scrollWidget -> insert( 'Prima::Calendar',
			origin => [0, 0],
			useLocale => 1,	# 日本語フォントのインストール必須(fonts-vlgothic)。
			size      => [ 150, 150 ],
			onChange  => sub {
					print $_[0] -> date_as_string, "\n";
				},
		);
	$cal -> set( font => {
					name => 'Fixed',
					size => 12,
				},
			);
	$cal -> date_from_time( localtime );
	$cal -> month(5);	# 6月

	# スクロール時にカレンダの位置を更新
	$scrollWidget -> onScroll( sub {
			my ($self, $dx, $dy) = @_;
			$cal -> origin(
					-$self -> deltaX,
					-$self -> deltaY,
				);
		});

	# カレンダの現在の幅と高さを取得する
	my ( $calWidth, $calHeight ) = $cal -> size;

	# カレンダの大きさに合わせてスクロール範囲を自動調整する
	$scrollWidget -> deltas( 400, 400 );	# どうすれば適切に移動させられる？


	Prima->run;
	say "終了。";
}
&asakunoGUIscrollWidget(@ARGV);


say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
