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
	my $scroll = $mw->Scrolled(	# スクロールバーメソッド(スクロールバーウィジェットとは違う)。
				'Canvas',	# キャンバス
				-scrollbars => 'ne',	# 上辺と右辺に配置。
				#-command => { say "test"},	Bad option `-command' at 〜〜〜
				#-jump => 1,	←☆非対応？
				#	Bad option `-jump' at /opt/homebrew/opt/perl/lib/perl5/site_perl/5.36/darwin-thread-multi-2level/Tk/Widget.pm line 205.
				#-elementborderwidth => 1,	←☆非対応？
				#	bad option "-jump": must be -after, -anchor, -before, -expand, -fill, -in, -ipadx, -ipady, -padx, -pady, or -side at /opt/homebrew/opt/perl/lib/perl5/site_perl/5.36/darwin-thread-multi-2level/Tk/Widget.pm line 1217.
			)->pack(
				);
	my $ovalId = $scroll->createOval( # 楕円
					10,
					20,
					170,
					190,
					-outline => 'blue',
					-width => 10,	# 線を太くする。
				);
	my $lineId = $scroll->createLine( # 線
					80,
					60,
					120,
					110,
					-fill => 'yellow',
					-tag => 'tagYellow',
				);
	$scroll->Subwidget('xscrollbar')->configure(	# 水平方向のスクロールバのみに影響する。
				-jump => 0,
				-activebackground => 'blue',	# マウスオーバによるスクロールバーの色変更。
				-activerelief => 'sunken',	# 描画方法を設定(どのように変わる？)。
				-borderwidth => 100,	# 辺の太さ変更。
				#-command => [ \&textchange_xscrollbar_textButton, $textButton, ],	関数を呼び出せない。
				#-command => [ \&textchange_xscrollbar_textButton, \$textButton, ],	関数を呼び出せない。
				#-command => [ &textchange_xscrollbar_textButton, $textButton, ],	関数を呼び出せるが、引数を渡せない。
				#-command => [ &textchange_xscrollbar_textButton, \$textButton, ],	関数を呼び出せるが、引数を渡せない。
				#-command => &textchange_xscrollbar_textButton,	関数を呼び出せるが、引数を渡せない。
				#-command => \&textchange_xscrollbar_textButton,	関数を呼び出せない。
				#-command => [ &textchange_xscrollbar_textButton, '引数渡し', ],	関数を呼び出せるが、引数を渡せない。
				#-command => { $textButton = decode('utf8', 'スクロールバークリック') },	クリックせずとも呼び出されている(なぜ？)。
				#-command => [ &textchange_xscrollbar_textButton, $textButton, ],	クリックせずとも呼び出せていた(ありえないぞ)。
			);

	MainLoop;
	say "終了。";	# exit終了になるため、出力されない。
}
&asakunoGUIWidget(@ARGV);

sub textchange_xscrollbar_textButton() {
	# 水平方向のスクロールバークリックにより、テキストボタンの文字列変更用関数。
	my ($xscroll, $textButton, $tmp, ) = @_;
	say "scroll変数：$xscroll";
	say "ボタンのテキスト：$textButton";
	say "tmp：$tmp";
	#$textButton = decode('utf8', $asakuno);	# ボタンの文字列変更。
	$$textButton = decode('utf8', 'スクロールバークリック');	# ボタンの文字列変更。
}


say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
