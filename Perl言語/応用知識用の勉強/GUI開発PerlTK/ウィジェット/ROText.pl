package perlStudyguiTk;
$VERSION = "0.003";
use v5.24;
#use utf8;	←☆sayなどで、通常の文字列を扱えなくなってしまう。
use Tk;
use Encode qw(decode);
require Tk::ROText;
use Cwd;	# カレントディレクトリ呼び出しモジュール。


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "Perl/TK開発でのウィジェットについて(Pack利用)";

sub asakunoGUIWidget() {
	my $currentDir = getcwd();	# カレントディレクトリ取得。
	my $mw = MainWindow->new;
	$mw->title(decode('utf8', "読み取り専用テキスト(usePack)"));
	$asakuno = decode('utf8', $asakuno);
	my $textButton = decode('utf8', $asakuno[0]);

	# 以下、ウィジェット生成。
	my @files = glob "$currentDir/*md";
#	say "@files";
	$mw->Button(
			-textvariable => \$asakuno,
			-command => sub { exit },	# 終了ボタン。
		)->pack(
			);
	my $readonly = $mw->ROText(
		)->pack(
				-fill => 'both',	# x,y方向に広げる。
				-expand => 1,		# 空き領域まで広げる。
			);
	open my $filefh, '<:encoding(utf8)', $files[0] or die "$files[0]のファイルオープン失敗($!)";
	while( <$filefh> ) {
		chomp;
		$readonly->insert('end', $_ . "\n");
	}
	close $filefh;

	MainLoop;
	say "終了。";	# exit終了になるため、出力されない。
}
&asakunoGUIWidget(@ARGV);

say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
