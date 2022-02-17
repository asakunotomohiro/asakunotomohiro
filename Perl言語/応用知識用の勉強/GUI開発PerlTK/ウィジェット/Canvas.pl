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
	$mw->title(decode('utf8', "キャンバス(usePack)"));
	my $textButton = decode('utf8', $asakuno[0]);

	# 以下、ウィジェット生成。
		# 終了ボタン。
	my $button = $mw->Button(
				-textvariable => \$textButton,
				-command => sub { exit },
			)->pack();

		# 言わずもがなのキャンバスウィジェット(今回の本命)。
	my $canvas = $mw->Canvas(
			)->pack(
				);
			# 楕円
	my $ovalId = $canvas->createOval(
					10,
					20,
					170,
					190,
					-outline => 'blue',
					-width => 10,	# 線を太くする。
				);
			# 線
	my $lineId = $canvas->createLine(
					80,
					60,
					120,
					110,
					-fill => 'yellow',
					-tag => 'tagYellow',
				);

	# 以下、図形の型取得。
	my $itemType = $canvas->type('tagYellow');
	say $itemType;	# line
	$itemType = $canvas->type('tagOval');
	say $itemType;	# 空文字列(undef)

	# 以下、楕円図形へのタグ付与。
#	$canvas->addtag('tagOval', 'above', $ovalId, );
#	my $itemType = $canvas->type('tagOval');
#	say $itemType;	# line	←☆あり得ない結果が出てきた。
#	my $itemType = $canvas->type('tagYellow');
#	say $itemType;	# line

#	$canvas->addtag('tagOval', 'below', $ovalId, );
#	my $itemType = $canvas->type('tagOval');
#	say $itemType;	# 空文字列(undef)	←☆あり得ない結果が出てきた。
#	my $itemType = $canvas->type('tagYellow');
#	say $itemType;	# line

	$canvas->addtag('tagOval', 'withtag', $ovalId, );	# 第2引数は、これを使うのが当たり前？
	my $itemType = $canvas->type('tagOval');
	say $itemType;	# oval
	my $itemType = $canvas->type('tagYellow');
	say $itemType;	# line

	# 以下、バインド設定。
	$canvas->bind(
				$lineId,
				'<Enter>',	# マウスオーバしたとに反応するのであって、キーボード操作は無関係。
				sub{
					$textButton = decode('utf8', $asakuno[1]);	# ボタンの文字列変更。
					$canvas->itemconfigure(
						'tagYellow',	# このタグが付いている図形に対して変更する。
						-width => 30,	# 線を太くする。
					),
				},
		);
	my $over = $canvas->bind(
				'tagOval',
				'<Enter>',	# マウスオーバしたとに反応するのであって、キーボード操作は無関係。
				sub{
					$textButton = decode('utf8', $asakuno[2]);	# ボタンの文字列変更。
					$canvas->itemconfigure(
						$ovalId,	# このタグが付いている図形に対して変更する。
						-width => 15,	# 線を太くする。
						-outline => 'green',	# 輪郭線色変更。
					),
				},
		);
	my $mousesmallx;
	my $mousesmally;
	my $mousebigx;
	my $mousebigy;
	my $mouse = $canvas->bind(
				'tagOval',
				'<ButtonPress>',	# マウスクリックしたときに反応する(左右どちらでも)。
				sub{
					$textButton = decode('utf8', 'マウスボタンクリック');	# ボタンの文字列変更。
					$canvas->itemconfigure(
							$ovalId,	# このタグが付いている図形に対して変更する。
							-outline => 'purple',	# 輪郭線色変更。
						),
					#say Ev('x') . Ev('y');
					#say Ev('x');
					#say Ev('y');
					$mousesmallx = Ev('x');
					$mousesmally = Ev('y');
					$mousebigx = Ev('X');
					$mousebigy = Ev('Y');
					say "mousesmallx=>$mousesmallx, mousesmally=>$mousesmally, mousebigx=>$mousebigx, mousebigy=>$mousebigy,";
					# mousesmallx=>Tk::Ev=SCALAR(0x7fd98b0aa4c8),
					# mousesmally=>Tk::Ev=SCALAR(0x7fd98a0d6908),
					# mousebigx=>Tk::Ev=SCALAR(0x7fd98a0d67d0),
					# mousebigy=>Tk::Ev=SCALAR(0x7fd989953428),
					#say "mousesmallx=>$mousesmallx->[0],\nmousesmally=>$mousesmally->[0],\nmousebigx=>$mousebigx->[0],\nmousebigy=>$mousebigy->[0],";
					say "mousesmallx=>$$mousesmallx,\nmousesmally=>$$mousesmally,\nmousebigx=>$$mousebigx,\nmousebigy=>$$mousebigy,";
					# mousesmallx=>x,
					# mousesmally=>y,
					# mousebigx=>X,
					# mousebigy=>Y,
				},
		);

	say "-" x 30;
	# 以下、タグ検索。
	my @tagfindOval = $canvas->find(
			'above',
			'tagOval',
		);
	say "@tagfindOval";	# 2
	say "$tagfindOval[0]";	# 2
	say "$tagfindOval[1]";	# 空文字列(undef)
	my $scalarfindOval = $canvas->find(
			'above',
			$ovalId,
		);
	say "$scalarfindOval";	# ARRAY(0x7f9e08100ce8)
	say "$scalarfindOval->[0]";	# 2
	say "$scalarfindOval->[1]";	# 空文字列(undef)
	my @tagfindOval = $canvas->find(
			'below',
			'tagOval',
		);
	say "@tagfindOval";	# 空文字列(undef)
	my @tagfindAll = $canvas->find(
			'all',
		);
	say "@tagfindAll";	# 1 2

	say "-" x 30;
	# 以下、タグ取得。
	my @tags = $canvas->gettags(
			'tagOval',
		);
	say "@tags";	# tagOval	←☆タグ検索がこの結果かと思っていたよ。
	my @tags = $canvas->gettags(
			$ovalId,
		);
	say "@tags";	# tagOval	←☆タグ検索がこの結果かと思っていたよ。

	say "-" x 30;
	# 以下、タグ削除。
#	my @tags = $canvas->find(
#			'all',
#		);
#	say "@tags";	# 1 2
#	my @tags = $canvas->gettags(
#			'tagOval',
#		);
#	say "@tags";	# tagOval
#	$canvas->dtag('tagOval');	タグ削除
#	my @tags = $canvas->gettags(
#			'tagOval',
#		);
#	say "@tags";	# 空文字列(undef)
#	my @tags = $canvas->find(
#			'all',
#		);
#	say "@tags";	# 1 2


	say "-" x 30;
	# 以下、bbox
	my ($x, $y, $width, $height) = $canvas->bbox( 'tagOval' );
	say "x=>$x, y=>$y, width=>$width, height=>$height";	# x=>9, y=>19, width=>171, height=>191

	say "-" x 30;
	# 以下、座標変換
	say ">" x 30;
	$mousesmallx = Ev('x');
	say "mousesmallx=>$mousesmallx";	# mousesmallx=>Tk::Ev=SCALAR(0x7f943926e478)
	say "mousesmallx--->$$mousesmallx";	# mousesmallx--->x
	$mousesmally = Ev('y');
	say "mousesmally=>$mousesmally";	# mousesmally=>Tk::Ev=SCALAR(0x7f943a061198)
	say "mousesmally--->$$mousesmally";	# mousesmally--->y
	$mousebigx = Ev('X');
	say "mousebigx=>$mousebigx";	# mousebigx=>Tk::Ev=SCALAR(0x7f943a0611c8)
	say "mousebigx--->$$mousebigx";	# mousebigx--->X
	$mousebigy = Ev('Y');
	say "mousebigy=>$mousebigy";	# mousebigy=>Tk::Ev=SCALAR(0x7f943a0611b0)
	say "mousebigy--->$$mousebigy";	# mousebigy--->Y
	say "<" x 30;
	say "mousesmallx=>$mousesmallx, mousesmally=>$mousesmally, mousebigx=>$mousebigx, mousebigy=>$mousebigy";	# 空文字列

	MainLoop;
	say "終了。";	# exit終了になるため、出力されない。
}
&asakunoGUIWidget(@ARGV);


say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
