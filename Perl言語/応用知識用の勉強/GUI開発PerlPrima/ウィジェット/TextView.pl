package perlStudyguiPrimaTextView;
$VERSION = "0.001";
use v5.24;
#use utf8;	←☆sayなどで、通常の文字列を扱えなくなってしまう。
#use Prima qw(Application MsgBox);
use Prima qw(Application);
use Prima::TextView;
use Encode qw(decode);


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "Perl/Prima開発でのリッチテキストブラウザウィジェット";

sub asakunoGUItextView() {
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

	my $textView = $window -> insert( TextView =>
			text  => 'Hello from TextView!',
			pack  => {
					expand => 1,
					fill => 'both',
				},
		);


	my $tb = tb::block_create();
	my $text_width_px = $textView -> get_text_width($textView -> text);
	my $font_height_px = $textView -> font -> height;
	$tb -> [tb::BLK_WIDTH]  = $text_width_px;
	$tb -> [tb::BLK_HEIGHT] = $font_height_px;
	$tb -> [tb::BLK_BACKCOLOR] = cl::Back;
	$tb -> [tb::BLK_FONT_SIZE] = int($font_height_px) + tb::F_HEIGHT;
	# Add an operation that draws the text:
	push @$tb, tb::text(0, length($textView -> text), $text_width_px);


	$textView -> {blocks} = [$tb];
	$textView -> recalc_ymap;

	$textView -> paneSize($text_width_px, $font_height_px);


	Prima->run;
	say "終了。";
}
&asakunoGUItextView(@ARGV);


say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
