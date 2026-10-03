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
	$mw->title(decode('utf8', "リストボックス(usePack)"));
	my $textButton = decode('utf8', $asakuno[0]);
	my $tomohiro = '空';

	# 以下、ウィジェット生成。
		# 終了ボタン。
	my $button = $mw->Button(
				-textvariable => \$textButton,
				-command => sub { exit },
			)->pack();

		# 言わずもがなのリストボックスウィジェット(今回の本命)。
	#$asakuno = '';
	my $listbox = $mw->Listbox(
				-height => 5,
				-width => 10,
				-background => 'white',
			)->pack(
				);
	# 表示する項目定義。
	#$asakuno = decode('utf8', $asakuno);	# 文字が表示されない。
	#$asakuno = decode('utf8', '朝来野');	←☆問題ない。
	$asakuno = decode('utf8', $asakuno[2]);	# 問題ない。
	my @itemsList = ("リスト1", "List2", $asakuno, decode('utf8', "りすと三"), );
	# リストボックスの項目を挿入。
	foreach my $item (@itemsList) {
		$listbox->insert('end', $item);
	}

		# 上記リスト選択により、ここのラベルに表示する。
		$tomohiro = decode('utf8', $tomohiro);
	my $label = $mw->Label(
			#-textvariable => \decode('utf8', $tomohiro),	←☆このやり方では駄目だった。
			-textvariable => \$tomohiro,
			-justify => 'left',	# 文字列を左揃え。	←☆中央配置になってしまう。
		)->pack(
				-fill => 'both',	# x,y方向に広げる。
			);
		# 選択イベントのバインド（単一選択）
	$listbox->bind('<<ListboxSelect>>', sub {
		# curselection()はインデックスの「リスト」として返る。
		my ($index) = $listbox->curselection;
		return unless defined $index;	# 未選択(解除)なら何もしない。
		my $text = $listbox->get($index);
		$tomohiro = $tomohiro . $text;	# 文字列追加。
	});

	MainLoop;
	say "終了。";	# exit終了になるため、出力されない。
}
&asakunoGUIWidget(@ARGV);


say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
