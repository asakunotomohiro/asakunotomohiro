package perlStudyguiTk;
$VERSION = "0.003";
use v5.24;
#use utf8;	←☆sayなどで、通常の文字列を扱えなくなってしまう。
use Tk;
#use Tk::EV;
#use Encode;
use Encode qw(decode);


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );	# なぜにデコードが必要ない？

say "Perl/TK開発でのウィジェットについて(Pack利用)";

sub asakunoGUIWidget() {
	my $mw = MainWindow->new;
	$mw->title(decode('utf8', "キャンバスとスクロールバー付き(usePack)"));
	my $textButton = decode('utf8', $asakuno[0]);

	# 以下、ウィジェット生成。
		# 終了ボタン。
	my $button = $mw->Button(
				-textvariable => \$textButton,
				-command => sub { exit },
			)->pack();

		# 言わずもがなのキャンバスウィジェット(キャンバスにスクロールバーをつけている)。
	my $xscrollbar = $mw->Scrollbar(	# 水平スクロールバーウィジェットの生成(スクロールバーのメソッドとは違う)。
					-orient => 'horizontal',	# 水平方向。
				)->pack(
					-fill => 'both',
					#-side => 'bottom',	下辺に配置
				);
	my $canvas = $mw->Canvas(
				-xscrollcommand => ['set' => $xscrollbar],	# スクロールバーとの連動用オプション。
				#-width => 50,
			)->pack(
					#-side => 'top',	上辺に配置
				);
	my $ovalId = $canvas->createOval( # 楕円
					10,
					20,
					170,
					190,
					-outline => 'blue',
					-width => 10,	# 線を太くする。
				);
	my $lineId = $canvas->createLine( # 線
					80,
					60,
					120,
					110,
					-fill => 'yellow',
					-tag => 'tagYellow',
				);
	$xscrollbar->configure(	# 水平方向のスクロールバのみに影響する。
				-jump => 0,
				-activebackground => 'blue',	# マウスオーバによるスクロールバーの色変更。
				-activerelief => 'sunken',	# 描画方法を設定(どのように変わる？)。
				-borderwidth => 6,	# 辺の太さ変更(今のところこの大きさが限界か？これ以上大きくした場合、大変見にくい)。
				#-command => ['xview' => $canvas],	# スクロールバークリック時の動作設定。
				-command => [\&textchange_xscrollbar_textButton, '第1引数', \$textButton, ],	# スクロールバークリック時の動作設定。
			);

	MainLoop;
	say "終了。";	# exit終了になるため、出力されない。
}
&asakunoGUIWidget(@ARGV);

sub textchange_xscrollbar_textButton() {
	# 水平方向のスクロールバークリックにより、テキストボタンの文字列変更用関数。
	#	今回はキャンバスウィジェットに対してスクロールバーをつけているため、スクロールするか不明(たぶんしない)。
	my ($oneArg, $textButton, $string, $move, $tmp, ) = @_;
	say "引数1：$oneArg";
	say "引数2：$textButton";
	say "文字列：$string";
	say "数字：$move";
	say "tmp：$tmp";
	$$textButton = decode('utf8', $asakuno);	# ボタンの文字列変更。
}


say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
