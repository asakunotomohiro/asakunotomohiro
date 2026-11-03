package perlStudyguiPrimaImageViewer;
$VERSION = "0.001";
use v5.24;
#use utf8;	←☆sayなどで、通常の文字列を扱えなくなってしまう。
#use Prima qw(Application MsgBox);
use Prima qw(Application);
use Prima::ImageViewer;
use Encode qw(decode);


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "Perl/Prima開発でのビットマップビューア";

sub asakunoGUIimageViewer() {
	my $file_path = 'sample.jpg';

	my $window = Prima::MainWindow->new(
		text => decode('utf8', 'タイトル'),
		font => {
#botu			name => 'Arial Unicode MS',
			name => 'fonts-vlgothic',
			size => 14,
		},
#		size => [650, 850,],	# 横, 縦
		size => [350, 500,],	# 横, 縦
	);

	my $imgFilePath = Prima::Image -> load($file_path);
	my $imageViewer = $window -> insert( ImageViewer =>
#			image => Prima::Image -> load($file_path),
			image => $imgFilePath,
#			zoom  => 1.0,	# 等倍。
			zoom  => 0.25,	# 4分の1
			pack  => {	# ウィンドウいっぱいに広げる設定
				fill => 'both',
				expand => 1,
			},
		);
	$imageViewer -> repaint;	# 再描画(真っ黒な表示になる -> X11/XQuartzに問題がある？)。
	print "画像の縦幅：", $imgFilePath -> height, " px\n" if defined $imgFilePath;
	print "画像の横幅：", $imgFilePath -> width, " px\n" if defined $imgFilePath;

	Prima->run;
	say "終了。";
}
&asakunoGUIimageViewer(@ARGV);


say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
