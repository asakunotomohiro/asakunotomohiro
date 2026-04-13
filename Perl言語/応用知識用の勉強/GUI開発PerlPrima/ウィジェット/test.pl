use Prima qw(Application);
use Prima qw(Buttons FrameSet);

sub widget() {
	my $window = Prima::MainWindow->new(
		text => 'タイトル',
		#text => decode('utf8', 'タイトル'),
		#font => {	# 効果をなさず、日本語が文字化けする。
		#	name => 'fonts-vlgothic',
		#	size => 14,
		#},
		size => [550, 250,],	# 横, 縦
	);

	my $frame = $window -> insert('FrameSet' =>
			pack          => {fill => 'both', expand => 1,},
			frameSizes    => [qw(60% *)],
			frameProfiles => [0, 0, { minFrameWidth => 123 },],
		);

	$frame -> insert_to_frame(0, Button =>
			bottom    => 50,
			text      => '~Ok',
		);


	Prima->run;
}
&widget();
