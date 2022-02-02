package perlStudyguiTk;
$VERSION = "0.002";
use v5.24;
use Tk;


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "Perl/TK開発でのGridジオメトリマネージャ";

sub asakunoGUIGrid() {
	my $mw = MainWindow->new;
	$mw->title("gridジオメトリマネージャ");

	# 以下、ウィジェット生成。
	$mw->Label(
				-text => "Label",
			)->grid(
			);		# ラベル。
	my $checkButton = $mw->Checkbutton(
				-text => "check1",
			)->grid(
				"-",
				$mw->Checkbutton(
						-text => "check1-check1",
				),
			);		# チェックボタン1つ目。
	$mw->Button(
				-text => "exit",
				-command => sub { exit }
			)->grid(
			);		# 終了ボタン。
	my @column = $mw->gridColumnconfigure(0);	# 現在のオプションとそれに対する値を取得する。
	my @row = $mw->gridRowconfigure(0);			# 現在のオプションとそれに対する値を取得する。
	say '@column：' . "@column";	# @column：-minsize 0 -pad 0 -uniform  -weight 0
	say '@row：' . "@row";			#    @row：-minsize 0 -pad 0 -uniform  -weight 0
	say "-" x 30;
	my $column_pad = $mw->gridColumnconfigure(0, -pad);	# 第2引数にオプション名を付けた場合、その値を取得する。
	say '$column_pad：' . "$column_pad";	# $column_pad：0
	say "-" x 30;
	$mw->gridColumnconfigure(0, -minsize => 500);	# 設定変更には、指定列・オプション名とその値を付ける。
	$mw->gridRowconfigure(0, -minsize => 300);		# 設定変更には、指定行・オプション名とその値を付ける。

	say '以下、重み付け ' . "-" x 30;
	$mw->gridColumnconfigure(0, -weight => 1);
	$mw->gridRowconfigure(   0, -weight => 3);

	say '以下、セルの最小サイズ ' . "-" x 30;
	$mw->gridColumnconfigure(0, -minsize => 100);
	$mw->gridRowconfigure(   0, -minsize => 300);

	say '以下、パッド ' . "-" x 30;
	$mw->gridColumnconfigure(0, -pad => 100);
	$mw->gridRowconfigure(   0, -pad => 300);

	MainLoop;
	say "終了。";	# 出力されない(exit終了のため)。
}
&asakunoGUIGrid(@ARGV);


say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
