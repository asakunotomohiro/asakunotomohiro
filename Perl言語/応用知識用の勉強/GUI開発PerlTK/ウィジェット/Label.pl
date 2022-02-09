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

sub asakunoGUIWidget() {
	my $mw = MainWindow->new;
	$mw->title(decode('utf8', "ラベル(usePack)"));
	my $textButton = decode('utf8', $asakuno[0]);

	# 以下、ウィジェット生成。
	my $button = $mw->Button(
				-textvariable => \$textButton,
				-command => sub { exit },
			)->pack();

	foreach my $asakuno ( @asakuno ) {
		$mw->Label(
				-textvariable => \decode('utf8', $asakuno),
				-justify => 'left',	# 文字列を左揃え。	←☆中央配置になってしまう。
			)->pack(
					-fill => 'both',	# x,y方向に広げる。
				);
	}

	foreach my $asakuno ( @asakuno ) {
		my $frame = $mw->Frame(	# フレーム。
			)->pack(
					-fill => 'both',	# x,y方向に広げる。
				);
		$frame->Label(
				-textvariable => \decode('utf8', $asakuno),
				#-justify => 'left',	# 文字列を左揃え。	←☆デフォルトでも中央配置になってしまう。
			)->pack(
					-side => 'left',	# フレーム内で左寄せ。
					#-side => 'top',	# フレーム内で積み上げ。
				);
		# フレームの使い回しでは中央よりになってしまった。
	}
	MainLoop;
	say "終了。";	# exit終了になるため、出力されない。
}
&asakunoGUIWidget(@ARGV);


say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
