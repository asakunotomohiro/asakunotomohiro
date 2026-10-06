package perlStudyguiTk;
$VERSION = "0.004";
use v5.24;
#use utf8;	←☆sayなどで、通常の文字列を扱えなくなってしまう。
use Tk;
use Tk::Table;
#use Encode;
use Encode qw(decode);


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );	# なぜにデコードが必要ない？

say "Perl/TK開発でのウィジェットについて(Pack利用)";

sub asakunoGUIWidget() {
	my $mw = MainWindow->new;
	$mw->title(decode('utf8', "テーブルウィジェット(usePack)"));
	my $textButton = decode('utf8', $asakuno[0]);
	my $tomohiro = '空';

	# 以下、ウィジェット生成。
		# 終了ボタン。
	my $button = $mw->Button(
				-textvariable => \$textButton,
				-command => sub { exit },
			)->pack();

		# 言わずもがなのリストボックスウィジェット(今回の本命)。
	my $table = $mw->Table(
				-rows => 10,
				-columns => 5,
				-scrollbars => 'se',
				-fixedrows => 1,
				-fixedcolumns => 1,
				-takefocus => 1,
			)->pack(
				-side => 'top',
				-fill => 'both',
				-expand => 'yes',
				);
	# 表示する項目定義。
	my %cells;	# ハッシュ
	my $widget = "";
#	my $msg = "";
#	my $rel = "";
	for( my $yy = 0; $yy < 20; $yy++ ) {
		for( my $xx = 0; $xx < 20; $xx++ ) {
			my ( $msg, $rel );	# ループの内側で変数宣言した場合、1周ごとに「別々の変数」が作られ、クロージャがそれぞれ自分の文字列を保持する。
			$widget = "cell$xx$yy";
			if($xx == 0) {
				$msg = "R$yy";
				$rel = "raised";
			}
			elsif(($yy == 0) and ($xx > 0)) {
				$msg = "C$xx";
				$rel = "raised";
			}
			else {
				$msg = "($xx, $yy)";
				$rel = "flat";
			}
#err			$$widget = $table->Button(
#err									-text => $msg,
#err									-relief => $rel,
#err									);
			my $btn = $table->Button(
				-text    => $msg,
				-relief  => $rel,
				-command => sub {
#err								\$tomohiro = $$cells{"cell${xx}${yy}"};
								$tomohiro = $msg;
							},
			);
#err			$table->put(
#err						$yy,
#err						$xx,
#err						$$widget,
#err						);
			$table->put( $yy, $xx, $btn, );
			$cells{"cell${xx}${yy}"} = $btn;
		}
	}

		# 上記リスト選択により、ここのラベルに表示する。
		$tomohiro = decode('utf8', $tomohiro);
	my $label = $mw->Label(
			#-textvariable => \decode('utf8', $tomohiro),	←☆このやり方では駄目だった。
			-textvariable => \$tomohiro,
			-relief => 'sunken',	# 枠
			-justify => 'left',	# 文字列を左揃え。	←☆中央配置になってしまう。
		)->pack(
				-fill => 'both',	# x,y方向に広げる。
			);

	MainLoop;
	say "終了。";	# exit終了になるため、出力されない。
}
&asakunoGUIWidget(@ARGV);


say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
