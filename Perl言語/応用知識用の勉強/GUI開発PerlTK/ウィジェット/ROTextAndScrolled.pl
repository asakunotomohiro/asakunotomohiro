use v5.24;
use Tk;
use Tk::ROText;
use Cwd;
use utf8;#	←☆扱いが難しい。

sub widget() {
	my $currentDir = getcwd();
	my $mw = MainWindow->new();
	$mw->title("読み取り専用テキストウィジェットにスクロールバーメソッド追加(usePack)");

	# 以下、ウィジェット生成。
	my @files = glob "$currentDir/*md";
	my $scroll = $mw->Scrolled( 'ROText',	# スクロールバーに読み取り専用テキストウィジェットを採用。
						-scrollbars => 'e',	# 右辺に垂直方向のスクロールバーをつける。
					)->pack(
						-fill => 'both',#	←☆(ROTextウィジェットを外側のウィンドウに対して)x,y方向に広げる。
						-expand => 1,#	←☆(ROTextウィジェットを外側のウィンドウに対して)空き領域まで広げる。
					);
	$scroll->Subwidget('yscrollbar')->configure(	# 個別設定は、複合ウィジェットとして扱う。
					-jump => 1,	# スクロールバー移動後に描写する(正確には、マウスでスライダ移動後にマウスを離した直後に描写する)
								#	デフォルトは0で、移動中も常に描写する。
					-relief => 'groove',	# ウィジェットの枠変更。
					-troughcolor => 'green',	# トラフの色変更(片方だけの変更は無理なようだ)。
					#-command => [\&commandFunc, ],
					#失敗(エラー)-command => ['yview' => $commandFunc, ],	# スクロールバークリック時の動作設定。
					#-command => [\&commandFunc, 'hoge',],	引数のみを渡すため、ROTextウィジェットと連動してくれない。
					#-command => [\&commandFunc, $scroll, ],	スクロールバーを渡すのはおかしいようだ。
					-command => [\&commandFunc, $scroll, ],
				);
	open my $filefh, '<:utf8', $files[0] or die "$files[0]のファイルオープン失敗($!)";
	while( <$filefh> ) {
		chomp;
		$scroll->insert('end', $_ . "\n");#	←☆読み取り専用テキストウィジェットに文字列を末尾から押し込む。
	}
	close $filefh;

	MainLoop;
}
&widget();

sub commandFunc() {
	# 関数内でスクロールさせる処理が必須になる(やり方が不明なため、スクロールと連動させることができない)。
	#say "arg：@_";	# arg：test scroll 1 pages	←☆wideキャラクタとのことだが？	カレントディレクトリに日本語名をつけているのが原因だ。
	#my ($onearg, $move, $first, $end, $tmp, ) = @_;
	#say "rotext：$onearg";	# hoge
	#say "textbox：$move";	# moveto
	#say "first：$first";	# 0.355872	←☆移動量？移動地点？
	#say "end：$end";	# 空文字列。
	#say "tmp：$tmp";	# 空文字列。

	my ($widget, $string, $move, ) = @_;
	say "widget：$widget";	# REF(0x126928290)
	say "string：$string";	# moveto
	say "move：$move";	# 0.355872	←☆移動量？移動地点？
	#say "widget：" . $widget->{0};
	say "widget：" . %$widget;
	while( my ($key, $value) = each %$widget ) {
		say "widget：key($key)->value($value)."
	}

#	my $hashConfigure = $widget->{Configure};
#	while( my ($key, $value) = each %$hashConfigure ) {
#		say "configure：key($key)->value($value)."
#	}

#	my $hashSubWidget = $widget->{SubWidget};
#	while( my ($key, $value) = each %$hashSubWidget ) {
#		say "subWidget：key($key)->value($value)."
#		# subWidget：key(ysbslice)->value(Tk::Frame=HASH(0x126e32890)).
#		# subWidget：key(scrolled)->value(Tk::ROText=HASH(0x12683fe88)).
#		# subWidget：key(xscrollbar)->value(Tk::Scrollbar=HASH(0x12683fe58)).
#		# subWidget：key(corner)->value(Tk::Frame=HASH(0x126e32f38)).
#		# subWidget：key(yscrollbar)->value(Tk::Scrollbar=HASH(0x126e33220)).
#		# subWidget：key(rotext)->value(Tk::ROText=HASH(0x12683fe88)).
#	}

#	my $hashSubWidget = $widget->{SubWidget};
#	my $hashROText = $hashSubWidget->{rotext};
#	while( my ($key, $value) = each %$hashROText ) {
#		say "roText：key($key)->value($value)."
#		# roText：key(_MENU_)->value(Tk::Menu=HASH(0x12e8d0980)).
#		# roText：key(ConfigSpecs)->value(HASH(0x12e8ed328)).
#		# roText：key(_Destroy_)->value(ARRAY(0x12e824990)).
#		# roText：key(_After_)->value(HASH(0x12e2bfe48)).
#		# roText：key(Configure)->value(HASH(0x12e90bcc8)).
#	}

#	my $hashSubWidget = $widget->{SubWidget};
#	my $hashROText = $hashSubWidget->{rotext};
#	my $hashConfigure = $hashROText->{Configure};
#	while( my ($key, $value) = each %$hashConfigure ) {
#		say "roTextConfigure：key($key)->value($value)."
#	}
#	my $ROTextYScrollcommand = $hashConfigure->{-yscrollcommand};
#	#say "oneARG：" . @$ROTextYScrollcommand[0];	# 
#	say "oneARG：@$ROTextYScrollcommand[0]";	# set
#	say "twoARG：" . @$ROTextYScrollcommand[1];	# Tk::Scrollbar=HASH(0x13f33df40)

#	my $hashSubWidget = $widget->{SubWidget};
#	my $hashROText = $hashSubWidget->{rotext};
#	my $hashConfigure = $hashROText->{Configure};
#	#while( my ($key, $value) = each %$hashConfigure ) {
#	#	say "roTextConfigure：key($key)->value($value)."
#	#}
#	my $ROTextYScrollcommand = $hashConfigure->{-yscrollcommand};
#	say "oneARG：@$ROTextYScrollcommand[0]";	# set
#	say "twoARG：" . @$ROTextYScrollcommand[1];	# Tk::Scrollbar=HASH(0x13f33df40)
#	my $hashScrollbar = @$ROTextYScrollcommand[1];
#	while( my ($key, $value) = each %$hashScrollbar ) {
#		say "scrollbar：key($key)->value($value)."
#	}

	my $hashSubWidget = $widget->{SubWidget};
	my $hashROText = $hashSubWidget->{rotext};
	my $hashScrollbar = $hashSubWidget->{yscrollbar};
	while( my ($key, $value) = each %$hashScrollbar ) {
		#say "scrollbar：key($key)->value($value)."
		# scrollbar：key(_XEvent_)->value(XEvent=SCALAR(0x14e2e7e48)).
		# scrollbar：key(_TkValue_)->value(.frame.ysbslice.scrollbar).
	}
	#$hashROText->{Configure}->{
	#		-command => sub { exit },
	#	};
	#$hashROText->{Configure}->(
	#		-command => sub { exit },
	#	);
	$hashROText->{Configure}->{'set' => $hashScrollbar};

}
