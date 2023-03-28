package perlStudyguiTk;
$VERSION = "0.003";
use v5.24;
#use utf8;	←☆sayなどで、通常の文字列を扱えなくなってしまう。
use Tk;
#use Tk::EV;
#use Encode;
use Cwd;
use Encode qw(decode);


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );	# なぜにデコードが必要ない？

say "Perl/TK開発でのウィジェットについて(Pack利用)";

sub asakunoGUIWidget() {
	my $currentDir = getcwd();
	my $mw = MainWindow->new;
	$mw->title(decode('utf8', "テキストウィジェットとスクロールバー付き(usePack)"));
	my $textButton = decode('utf8', $asakuno[0]);

	my @files = glob "$currentDir/*md";
	# 以下、ウィジェット生成。
		# 終了ボタン。
	my $button = $mw->Button(
				-textvariable => \$textButton,
				-command => sub { exit },
			)->pack(
				#-fill => 'both',
				#-expand => 1,
			);

	my $topFrame = $mw->Frame(
			-borderwidth => 10,
			-relief => 'ridge',
		)
		->pack(
			-side => 'top',
			-fill => 'both',
			-expand => 1,
		);
	my $bottomFrame = $mw->Frame(
			-borderwidth => 4,
			-relief => 'groove',
		)
		->pack(
			-side => 'bottom',
			-fill => 'both',
		);
		# テキストウィジェットにスクロールバーをつけている。
	my $xscrollbar = $bottomFrame->Scrollbar(
					-orient => 'horizontal',	# 水平スクロールバー
#				)->pack(
#					-fill => 'both',
#					-side => 'bottom',
				);
	my $yscrollbar = $topFrame->Scrollbar(	# 垂直スクロールバーウィジェットの生成(スクロールバーのメソッドとは違う)。
#				)->pack(
#					-fill => 'both',
#					-side => 'right',
				);
	my $text = $topFrame->Text(
				-wrap => 'none',	# 折り返し無し。
				-height => 10,
				-width => 50,
				-xscrollcommand => ['set' => $xscrollbar],	# スクロールバーとの連動用オプション。
				-yscrollcommand => ['set' => $yscrollbar],	# スクロールバーとの連動用オプション。
#			)->pack(
#					-fill => 'both',
#					-expand => 1,
				);
	$xscrollbar->configure(	# 水平方向のスクロールバのみに影響する。
				-command => ['xview' => $text],	# スクロールバークリック時の動作設定。
			);
	$yscrollbar->configure(	# 垂直方向のスクロールバのみに影響する。
				#-command => ['yview' => $text],	# スクロールバークリック時の動作設定。
				-command => [\&textchange_yscrollbar_textButton, '第1引数', \$textButton, \$yscrollbar, ],	# スクロールバークリック時の動作設定。
			);
	$xscrollbar->pack(
			-fill => 'x',
			#-fill => 'both',
			-expand => 1,
			#-side => 'bottom',	# 下辺
			-side => 'left',
			-anchor => 'w',	# 南側(左側)に固定。
		);
	$yscrollbar->pack(
			-fill => 'y',
			-side => 'right',	# 右辺
		);
	$text->pack(
			#-side => 'bottom',
			-fill => 'both',
			-expand => 1,
		);
	my $label = $bottomFrame->Label(
			# 本来はつけたくないウィジェットなのだが、右下のウィンドウを変更する記号が表示されっぱなしになるため、スクロールバーの矢印が隠れてしまい、やむなくその部分をラベルで塞いだ(どうすれば使わずに解決する？)。
			-text => "   ",
		)->pack(
				-side => 'right',
				#-expand => 1,
				-anchor => 'se',
			);
	open my $filefh, '<:utf8', $files[0] or die "$files[0]のファイルオープン失敗($!)";
	while( <$filefh> ) {
		chomp;
		$text->insert('end', $_ . "\n");	# 今回のウィジェットに文字列を末尾から押し込む。
	}
	close $filefh;

	#失敗	$yscrollbar->set(0, 0.5);
	#失敗	$yscrollbar->identify(0, 0.5);
	#失敗	$yscrollbar->fraction(0, 0.5);
	#失敗	$yscrollbar->delta(0, 0.5);

	MainLoop;
	say "終了。";	# exit終了になるため、出力されない。
}
&asakunoGUIWidget(@ARGV);

sub textchange_yscrollbar_textButton() {
	# 垂直方向のスクロールバークリックにより、テキストボタンの文字列変更用関数。
	my ($oneArg, $textButton, $yscroll, $string, $move, $tmp, $hoge, ) = @_;
	say "引数1：$oneArg";
	say "引数2：$textButton";
	say "文字列：$string";
	say "数字：$move";
	say "tmp：$tmp";
	say "hoge：$hoge";
	$$textButton = decode('utf8', $asakuno);	# ボタンの文字列変更。
	my ($first, $last) = $$yscroll->get();
	say "first：$first";
	say "last：$last";
	#失敗	$$yscroll->set($first, $last);
	#失敗	$$yscroll->delta($first, $last);
	#失敗	$$yscroll->fraction($first, $last);
	$$yscroll->set($first, $last);
}


say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
