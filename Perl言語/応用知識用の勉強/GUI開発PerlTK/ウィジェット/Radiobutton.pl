package perlStudyguiTk;
$VERSION = "0.003";
use v5.24;
#use utf8;	←☆sayなどで、通常の文字列を扱えなくなってしまう。
use Tk;
#use Encode;
use Encode qw(decode);


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );	# なぜにデコードが必要ない？

say "Perl/TK開発でのウィジェットについて(Pack利用)";

my $asakunotomohiro = 'green';
sub asakunoGUIWidget() {
	my $mw = MainWindow->new;
	$mw->title(decode('utf8', "ラジオボタン(usePack)"));
	my $textButton = decode('utf8', $asakuno[0]);

	# 以下、ウィジェット生成。
	my $button = $mw->Button(
				-textvariable => \$textButton,
				-command => sub { exit },
			)->pack(
				);

	my @asakuno = qw( yellow cyan magenta );
	my @tomohiro = qw( 黄色 シアン マゼンタ );	# なぜにデコードが必要ない？
	foreach my $num (1..3) {
		$mw->Radiobutton(
				-text => decode('utf8', $tomohiro[$num-1]),	# チェック欄への文字列記載処理。
				-value => $asakuno[$num-1],	# このラジオボタンに保持する値の設定。
				-variable => \$asakunotomohiro,	# このラジオボタンが選択された場合に、保持している値をこの変数に代入する。
				-command => [\&colorChange, $mw, $asakunotomohiro, ],	# 左クリック時に呼び出す関数ポインタ設定(無名関数)
				#-command => [\&colorChange, $mw, ],	# 左クリック時に呼び出す関数ポインタ設定(無名関数)
				#	色変わらず。
				#		関数に渡す変数に選択したラジオボタンの値を代入しているはずなのだが、代入されていないのが原因。
				#		回避するには、変数宣言を関数外にしておく必要がある(引数として渡さないと言うこと)。
				#		しかし、使いにくいプログラムができあがる。
				#		それは避けたいのだが、今の技術力では出来ない。
			)->pack(
				);
	}
	#say "@asakuno, $asakunotomohiro";
	MainLoop;
	say "終了。";	# 出力されない(exit終了のため)。
}
&asakunoGUIWidget(@ARGV);

sub colorChange() {
	# この関数内で、ラジオボタンのオプションを使うにはどうすれば良いのだろうか。
	my $mw = shift;
	my $color = shift;
	$mw->configure( -background => $color);
	#$mw->configure( -background => $asakunotomohiro);
	#say "$color";
}


say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
