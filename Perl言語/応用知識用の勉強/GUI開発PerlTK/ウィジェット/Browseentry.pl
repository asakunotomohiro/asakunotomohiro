package perlStudyguiTk;
$VERSION = "0.004";
use v5.24;
#use utf8;	←☆sayなどで、通常の文字列を扱えなくなってしまう。
use Tk;
#use Encode;
use Encode qw(decode);


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );	# なぜにデコードが必要ない？

say "Perl/TK開発でのウィジェットについて(Pack利用)";

sub asakunoGUIWidget() {
	my $mw = MainWindow->new;
	$mw->title(decode('utf8', "ブラウズエントリウィジェット(usePack)"));
	my $textButton = decode('utf8', $asakuno[0]);
	my $tomohiro = '空';

	# 以下、ウィジェット生成。
		# 終了ボタン。
	my $button = $mw->Button(
				-textvariable => \$textButton,
				-command => sub { exit },
			)->pack();

	# 表示する項目定義。
	$asakuno = decode('utf8', $asakuno);
	#$asakuno = decode('utf8', '朝来野');
	#$asakuno = decode('utf8', $asakuno[2]);
	my @itemsList = ("リスト1", "List2", $asakuno, decode('utf8', "りすと三"), );

		# 上記リスト選択により、ここのラベルに表示する。
		$tomohiro = decode('utf8', $tomohiro);

		# 言わずもがなのブラウズエントリウィジェット(今回の本命)。
	my $browseEntry = $mw->BrowseEntry(
				-label => "Font ",
				-variable => \$tomohiro,
				-choices => \@itemsList,
				-browsecmd => \&PrintFont,
			)->pack(
					-side => 'top',
					-fill => 'x',
				);

	my $label = $mw->Label(
			#-textvariable => \decode('utf8', $tomohiro),	←☆このやり方では駄目だった。
			-textvariable => \$tomohiro,
			-justify => 'left',	# 文字列を左揃え。	←☆中央配置になってしまう。
		)->pack(
				-fill => 'both',	# x,y方向に広げる。
			);

	MainLoop;
	say "終了。";	# exit終了になるため、出力されない。

	sub PrintFont {
		print "${tomohiro}選択。";
#		$tomohiro = "${tomohiro}";
	}
}
&asakunoGUIWidget(@ARGV);


say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
