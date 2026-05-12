package perlStudyguiPrimaFrameSet;
$VERSION = "0.001";
use v5.24;
#use utf8;	←☆sayなどで、通常の文字列を扱えなくなってしまう。
#use Prima qw(Application MsgBox);
use Prima qw(Application Buttons);
use Prima::FrameSet;
#use Encode;
use Encode qw(decode);


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "Perl/Prima開発でのフレームセット";

sub asakunoGUIframeSet() {
	my $window = Prima::MainWindow->new(
		text => decode('utf8', 'タイトル'),
		font => {	# 効果をなさず、日本語が文字化けする。
#botu			name => 'Arial Unicode MS',
			name => 'fonts-vlgothic',
			size => 14,
		},
		size => [550, 350,],	# 横, 縦
	);

	my $frame = $window -> insert( 'FrameSet' =>
			pack          => { fill => 'both', expand => 1 },
			frameSizes    => [qw(60% *)],
			frameProfiles => [ 0,0, { minFrameWidth => 123 }],
		);

	$frame->insert_to_frame( 0, Button =>
			bottom        => 50,
			text          => '~Ok',
		);

	Prima->run;
	say "終了。";
}
&asakunoGUIframeSet(@ARGV);


say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
