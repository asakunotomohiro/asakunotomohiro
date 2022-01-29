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
	$mw->Button(
				-text => "1one",
				-command => sub { exit },
			)->grid(
				$mw->Button(
							-text => "2two",
							-command => sub { exit },
						),		# 終了ボタン。
				$mw->Button(
							-text => "3three",
							-command => sub { exit },
						),		# 終了ボタン。
				$mw->Button(
							-text => "4four",
							-command => sub { exit },
						),		# 終了ボタン。
			);		# 終了ボタン。
	$mw->Button(
				-text => "exit",
				-command => sub { exit },
			)->grid(
				$mw->Button(
							-text => 'EXIT',
							-command => sub { exit },
						),
				#-columnspan => 2,
				#-rowspan => 2,
				-sticky => "news",	# ボタンを広げるために付けている。
			);		# 終了ボタン。
	$mw->Button(
				-text => "5five",
				-command => sub { exit },
			)->grid(
				-column => 2,
			);
	$mw->Button(
				-text => "6six",
				-command => sub { exit },
			)->grid(
				-column => 2,
			);
	MainLoop;
	say "終了。";	# 出力されない(exit終了のため)。
}
&asakunoGUIGrid(@ARGV);


say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
