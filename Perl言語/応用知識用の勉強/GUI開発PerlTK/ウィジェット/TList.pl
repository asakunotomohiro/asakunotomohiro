package perlStudyguiTk;
$VERSION = "0.003";
use v5.24;
#use utf8;	←☆sayなどで、通常の文字列を扱えなくなってしまう。
use Tk;
use Encode qw(decode);
use Cwd;	# カレントディレクトリ呼び出しモジュール。
require Tk::TList;


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "Perl/TK開発でのウィジェットについて(Pack利用)";

my $tlist;	# オブジェクト指向プログラミングとしてあるまじき利用。
sub asakunoGUIWidget() {
	my $currentDir = getcwd();	# カレントディレクトリ取得。
	my $mw = MainWindow->new;
	$mw->title(decode('utf8', "笊リスト(usePack)"));
	$asakuno = decode('utf8', $asakuno);
	my $textLabel = decode('utf8', $asakuno[0]);

	# 以下、ウィジェット生成。
	my $button = $mw->Button(
			-textvariable => \$asakuno,
			-command => sub { exit },	# 終了ボタン。
		)->pack(
			);
	my $label = $mw->Label(
			-textvariable => \$textLabel,
		)->pack(
				-fill => 'both',	# x,y方向に広げる。
				-expand => 1,		# 空き領域まで広げる。
			);
	$tlist = $mw->Scrolled('TList',
			#-browsecmd => [ \&filename, \$textLabel, ],	←☆扱いが分からないため封印。
		)->pack(
				-fill => 'both',	# x,y方向に広げる。
				-expand => 1,		# 空き領域まで広げる。
			);

	my @files = glob "$currentDir/*md";
	say "@files";
	#open my $filefh, '<:encoding(utf8)', $files[0] or die "$files[0]のファイルオープン失敗($!)";
	#while( <$filefh> ) {
	#while( @files ) {	←☆固まる。無限ループなのか？理由が分からない。
	while( <*md> ) {	# ここでカレントディレクトリ配下のマークダウンファイルを表示する。
		chomp;
		$tlist->insert(
				'end',
				-text => decode('utf8', "$_"),
			);
	}
	#close $filefh;


	MainLoop;
	say "終了。";	# exit終了になるため、出力されない。
}
&asakunoGUIWidget(@ARGV);

sub filename() {
	# ここは、クリックで選んだ時に呼び出される関数。
#	foreach my $value ( @arg) {
#		say "---<$$value>---";	←☆---<朝来野>---が出力されたが、他にも文字化けしたものが表示された。
#	}
	my $label = shift;
	#my @arg = @_;
	#say "@arg><$$label>";

	$$label = decode('utf8', '選択実施。');
	say "infoSelection->" . $tlist->infoSelection->[0];	# 2回呼び出される。
}

say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
