package perlStudyguiPrimaPodView;
$VERSION = "0.001";
use v5.24;
#use utf8;	←☆sayなどで、通常の文字列を扱えなくなってしまう。
#use Prima qw(Application MsgBox);
use Prima qw(Application);
use Prima::PodView;
use Encode qw(decode);


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "Perl/Prima開発でのPODブラウザウィジェット";

my $outputString = <<"END";
=head1 名前：\n\n
私は${asakuno}だ。\n
END
my $strOutput = decode('utf8', "${outputString}");

sub asakunoGUIpodView() {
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

	my $podview = $window-> insert( 'Prima::PodView',
			pack => {
					fill => 'both',
					expand => 1,
				},
		);
	$podview-> open_read;
#	$podview-> read("=head1 NAME\n\nI'm also a pod!\n\n");
	$podview-> read($strOutput);	# 目次は自動生成なのだろう。
#	$podview-> read($outputString);	←☆これは文字化け表示。
	$podview-> close_read;


	Prima->run;
	say "終了。";
}
&asakunoGUIpodView(@ARGV);


say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
