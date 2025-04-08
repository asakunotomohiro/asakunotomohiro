package perlStudyguiPrimaFONT;
$VERSION = "0.001";
use v5.24;
#use utf8;	←☆sayなどで、通常の文字列を扱えなくなってしまう。
#use Prima qw(Application MsgBox);
use Prima qw(Application Label);
#use Encode;
use Encode qw(decode);

#use utf8;
#binmode STDOUT, ':utf8';	# 標準出力をUTF-8に設定


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "Perl/Prima開発での利用可能なフォント確認";

sub asakunoGUIfont() {
#	my @fonts = Prima::Font->enum;
#	for my $f (@fonts) {
#		print $f->{name}, "\n";
#	}
##	Prima->run;
##	say "終了。";	# 出力されない(exit終了のため)。
# ---
	# アプリケーションの初期化（Windowを開かずフォント名だけ取る）
#err	my $dummy = Prima::Application->new;

	# フォント名一覧を取得
#botu	my @fonts = Prima::Drawable->get_font_names;
#botu	my @fonts = $::application->get_font_names;
#botu	my @fonts = Prima::Drawable->get_font_names;

	# 表示
#	for my $font (@fonts) {
#		print "$font\n";
#	}


#	my @fonts = Prima::Drawable->get_font_names;
#
#	my $window = Prima::MainWindow->new(
#		text => 'フォントテスト',
#		size => [400, 300],
#	);
#
#	my $y = 260;
#	for my $font (@fonts) {
#		$window->insert(Label =>
#			text => $font,
#			font => { name => $font, size => 12 },
#			origin => [10, $y],
#		);
#		$y -= 20;
#		last if $y < 0;
#	}
#
#	run Prima;
}
&asakunoGUIfont(@ARGV);


say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
