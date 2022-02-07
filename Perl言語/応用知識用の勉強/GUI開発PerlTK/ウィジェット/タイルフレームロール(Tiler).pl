package perlStudyguiTk;
$VERSION = "0.003";
use v5.24;
#use utf8;	←☆sayなどで、通常の文字列を扱えなくなってしまう。
use Tk;
use Encode qw(decode);


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "Perl/TK開発での基本ボタン作成(Pack利用)";

sub asakunoGUITiler() {
	my $mw = MainWindow->new;
	$mw->title(decode('utf8', "タイルフレームロール(usePack)"));

	# 以下、タイルフレームロールウィジェット生成。
	my $tileFrame = $mw->Scrolled('Tiler', -columns => 7, -rows => 12)
		->pack(
				-expand => 1,	# 空き領域まで広げる。
				-fill => 'both',	# x,y方向に広げる。
			);

	# 以下、ウィジェット生成。
	my @list = (
			'arrow',				# 左下から右上に向かった矢印カーソル
			'draft_large',			# arrowに比べて線が細いカーソル(左下から右上向き)。
			'draft_small',			# draft_largeの小さい版カーソル。
			'right_ptr',			# 通常カーソル(?)の向き(left_ptr)を左下から右上向きに変えた形。
			'left_ptr',				# 通常のカーソル？(右下から左上向きのカーソル)
			'top_left_arrow',		# 右下から左上向きのカーソル。
			'center_ptr',			# 下から上向きのカーソル。

			'xterm',				# 文字入力型カーソル。
			'watch',				# 時計型カーソル。
			'sizing',				# 大きさ変更を表す矢印カーソル。

			'dot',					# 黒点。
			'circle',				# 丸型カーソル
			'exchange',				# 回転を表したカーソル。

			'fleur',				# 上下左右を指すカーソル。
			'plus',					# 小さい十字型カーソル(プラス記号を表している？)。
			'tcross',				# 十字型カーソル(細い線)。
			'crosshair',			# 通常の十字型カーソル。
			'cross',				# 十字路を模したように見えるカーソル。
			'diamond_cross',		# 十字路を模した周りを囲む形のカーソル。
			'cross_reverse',		# 十字路にさらに十字路を15度傾けたのが一緒になったカーソル。
			'X_cursor',				# X印のカーソル

			'hand2',				# 左を指す白い手。
			'hand1',				# 右上を指す黒い手。

			'top_left_corner',		# 右下から左上の角(左上角)を指したカーソル。
			'top_right_corner',		# 左下から右上の角(右上角)を指したカーソル。
			'bottom_right_corner',	# 左上から右下の角(右下角)を指したカーソル。
			'bottom_left_corner',	# 右上から左下の角(左下角)を指したカーソル。

			'double_arrow',			# 上下に矢印がついたカーソル。
			'based_arrow_down',		# 下向きのカーソル(郵便番号記号に似ている)。
			'based_arrow_up',		# 上向きのカーソル(郵便番号記号の逆向き)

			'ul_angle',				# 左上の角を表していると思われるカーソル。
			'ur_angle',				# 右上の角を表していると思われるカーソル。
			'lr_angle',				# 右下の角を表していると思われるカーソル。
			'll_angle',				# 左下の角を表していると思われるカーソル。

			'sb_v_double_arrow',	# 二重線になった上下矢印カーソル。
			'sb_h_double_arrow',	# 二重線になった左右矢印カーソル。
			'sb_up_arrow',			# 二重線になった上矢印カーソル。
			'sb_right_arrow',		# 二重線になった右矢印カーソル。
			'sb_down_arrow',		# 二重線になった下矢印カーソル。
			'sb_left_arrow',		# 二重線になった左矢印カーソル。

			'top_side',				# 上辺を指した(下から上向きの)カーソル。
			'right_side',			# 右辺を指した(左から右向きの)カーソル。
			'bottom_side',			# 底辺を指した(上から下向きの)カーソル。
			'left_side',			# 左辺を指した(右から左向きの)カーソル。

			'dotbox',				# 四角の真ん中に黒点。
			'rtl_logo',				# GoogleChromeの四角版
			'icon',					# 四角い(黒枠の内側に、斜線の幅があり、その中は白色。)
			'iron_cross',			# 白の十字を15度傾け、それが黒塗りの四角に当てはめられたカーソル。
			'draped_box',			# 四角の中にだらけた十字路がある。
			'box_spiral',			# 四角の渦巻き型カーソル。

			'top_tee',				# T型のカーソル。
			'right_tee',			# T型を右に90度傾けた形のカーソル。
			'bottom_tee',			# T型を逆向きにしたカーソル。
			'left_tee',				# T型を左に90度傾けた形のカーソル。

			'question_arrow',		# ？記号を表しているように見えない疑問符型のカーソル。
			'heart',				# ハート型のカーソル。
			'star',					# 星形カーソル。
			'spider',				# 蜘蛛形カーソル。
			'gobbler',				# 雄七面鳥絵カーソル。
			'pirate',				# 海賊型のカーソル。
			'bogosity',				# いんちき記号らしいが、何を表しているのか全く分からない。
			'clock',				# おじいさんの古時計に感じに思えるが、小さいため、判別不可能。
			'shuttle',				# 再使用型宇宙機
			'boat',					# ボート絵カーソル
			'coffee_mug',			# 珈琲カップ型のカーソル。
			'spraycan',				# スプレー缶型カーソル。
			'sailboat',				# 小型帆船
			'umbrella',				# 雨傘型カーソル。
			'trek',					# 登山道
			'target',				# 照準型カーソル。
			'gumby',				# 喜劇人形型のカーソル。
			'man',					# 大の字になった人形のカーソル。
			'pencil',				# 左上から右下向きの鉛筆型カーソル。
			'mouse',				# 下向きのネズミと思われるカーソル(もしかして、コンピュータマウス？)。
			'leftbutton',			# 3種類のボタンのうち左端が押された(?)状態のカーソル。
			'middlebutton',			# 3種類のボタンのうち真ん中が押された(?)状態のカーソル。
			'rightbutton',			# 3種類のボタンのうち右端が押された(?)状態のカーソル。
			);
	my @buttonList; # ボタンを格納する。
	while( my($index, $value) = each @list ){
		push @buttonList, $tileFrame->Button(	# フレームにボタンを紐付けている。
				-textvariable => \$value,
				-cursor => $value,	# マウスオーバ時のマウスカーソル形状変更設定
				-command => sub { $mw->destroy },
				#-width => 10,	←☆カーソルの大きさ変わらず。
				#-height => 10,	←☆カーソルの大きさ変わらず。
			#)->pack(); # フレームに格納するため、ボタンにはジオメトリマネージャを付けない。
			);
	}
	$tileFrame->Manage(@buttonList);	# フレームにボタンを表示させる。

	MainLoop;
}
&asakunoGUITiler(@ARGV);


say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
