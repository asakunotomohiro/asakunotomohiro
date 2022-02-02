package perlStudyguiTk;
$VERSION = "0.002";
use v5.24;
use Tk;


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "Perl/TK開発でのGridジオメトリマネージャ";

sub asakunoGUIGrid() {
	my $mw = MainWindow->new;
	$mw->title("gridジオメトリマネージャ");

	# 以下、ウィジェット生成。
	my $twoButton;
	my $threeButton;
	my $fourButton;
	my $fileButton = $mw->Button(
				-text => "1one",
				-command => sub { exit },
			)->grid(
				$twoButton = $mw->Button(
							-text => "2two",
							-command => sub { exit },
						),		# 終了ボタン。
				$threeButton = $mw->Button(
							-text => "3three",
							-command => sub { exit },
						),		# 終了ボタン。
				$fourButton = $mw->Button(
							-text => "4four",
							-command => sub { exit },
						),		# 終了ボタン。
			);		# 終了ボタン。
	my $bigExitButton;
	my $exitButton = $mw->Button(
				-text => "exit",
				-command => sub { exit },
			)->grid(
				$bigExitButton = $mw->Button(
							-text => 'EXIT',
							-command => sub { exit },
						),
				-columnspan => 2,
				-sticky => "news",	# ボタンを広げるために付けている。
			);		# 終了ボタン。
	$threeButton->gridRemove();	# 上記の3threeボタンが消えた。
	$exitButton->gridRemove();	# exitボタンが消えた(EXITボタンは健在)。
	sleep 3;
	MainLoop;
	say "終了。";	# 出力されない(exit終了のため)。
}
&asakunoGUIGrid(@ARGV);


say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
