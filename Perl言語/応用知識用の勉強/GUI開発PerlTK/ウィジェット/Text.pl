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

		# テキストウィジェットにスクロールバーをつけている。
	my $xscrollbar = $mw->Scrollbar(
					-orient => 'horizontal',	# 水平スクロールバー
#				)->pack(
#					-fill => 'both',
#					-side => 'bottom',
				);
	my $yscrollbar = $mw->Scrollbar(	# 垂直スクロールバーウィジェットの生成(スクロールバーのメソッドとは違う)。
#				)->pack(
#					-fill => 'both',
#					-side => 'right',
				);
	my $text = $mw->Text(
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
				-command => ['yview' => $text],	# スクロールバークリック時の動作設定。
			);
	$xscrollbar->pack(
			-fill => 'both',
			-side => 'bottom',	# 下辺
		);
	$yscrollbar->pack(
			-fill => 'both',
			-side => 'right',	# 右辺
		);
	$text->pack(
			-side => 'bottom',
			-fill => 'both',
			-expand => 1,
		);
	open my $filefh, '<:utf8', $files[0] or die "$files[0]のファイルオープン失敗($!)";
	while( <$filefh> ) {
		chomp;
		$text->insert('end', $_ . "\n");#	←☆今回のウィジェットに文字列を末尾から押し込む。
	}
	close $filefh;

	MainLoop;
	say "終了。";	# exit終了になるため、出力されない。
}
&asakunoGUIWidget(@ARGV);

sub textchange_yscrollbar_textButton() {
	# 垂直方向のスクロールバークリックにより、テキストボタンの文字列変更用関数。
	my ($yscroll, $textButton, $tmp, ) = @_;
	say "text変数：$yscroll";
	say "ボタンのテキスト：$textButton";
	say "tmp：$tmp";
	$textButton = decode('utf8', $asakuno);	# ボタンの文字列変更。
}


say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
