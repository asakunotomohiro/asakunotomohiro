use v5.24;
use Encode;
use utf8;
use File::Spec::Functions;	# ディレクトリ操作。
no warnings 'experimental::smartmatch';	# switch用警告抑止。

our $VERSION = "0.002";
BEGIN { push @INC, "."; };

my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

binmode STDOUT, ':encoding(UTF-8)';
binmode STDIN,  ':encoding(UTF-8)';
binmode STDERR, ':encoding(UTF-8)';

say "ハッシュの利用方法の確認プログラム。";

package main;
use Win32::OLE qw(in with CP_UTF8);
use Win32::OLE::Const 'Microsoft Excel';
use Win32::OLE::Variant;
use Carp;
use Excel::hash;

my $localtoday = sub {
	my %dayweek = (
			0=>'日曜日',	# Sunday
			1=>'月曜日',	# Monday
			2=>'火曜日',	# Tuesday
			3=>'水曜日',	# Wednesday
			4=>'木曜日',	# Thursday
			5=>'金曜日',	# Friday
			6=>'土曜日',	# Saturday
		);
	my ($sec, $min, $hour, $mday, $mon, $year, $wday, $yday, $isdst) = localtime(time);
	$year += 1900;	# 年は1900年を加算する必要がある。
	$mon += 1;	# 月は0始まりなので、1加算が必要。
	my $wwday = $dayweek{$wday};	# 日曜日から0始まりになる。
	$yday += 1;	# 1月1日が0始まりなので、1加算が必要。
	#say "($sec, $min, $hour, $mday, $mon, $year, $wwday, $yday, $isdst)";
$sec = sprintf "%02d", $sec;	# 秒
$min = sprintf "%02d", $min;	# 分
$hour = sprintf "%02d", $hour;	# 時
$mday = sprintf "%02d", $mday;	# 月の日付
$mon = sprintf "%02d", $mon;	# 月
$year = sprintf "%04d", $year;	# 1900年からの年数(ゆえに、上記で加算した)
#$wday = sprintf "%02d", $wday;	# 曜日
$yday = sprintf "%02d", $yday;	# 年の日付(0始まり)
$isdst = sprintf "%02d", $isdst;	# 夏時間有効の場合に真になり、そうでなければ偽。
	say "現在：$year/$mon/$mday($wwday) $hour:$min:$sec";	# YYYY/MM/DD(w) HH:MM:SS
	my @today = ($year, $mon, $mday, $hour, $min, $sec, $wday, $yday, $isdst);	# 年,月,日,時,分,秒,曜日,年間通算,夏時間有無。
	return @today
};

sub DESTROY {
	my $utf8 = find_encoding('UTF-8');
	my $shiftJIS = find_encoding('Shift-JIS');
	my $self = shift;
	if( Win32::OLE->LastError() ) {
		my $errMas = $utf8->decode(Win32::OLE->LastError());
		# ファイル名(Path含む)が文字化けしてしまう(困る)。
		say "<$errMas>"
	}

	if( $self->{excel} ) {
		$self->{excel}->{DisplayAlerts} = 0;
		my $childExcel = $self->{childexcel};	# エクセルとして開いているブックオブジェクトの取得。
		#foreach my $excelBook ( @$childExcel ) {
		while( my( $index, $excelBook ) = each @$childExcel ) {
say "保存用ブック名：$excelBook->{Name}";
			if( $excelBook->{Saved} == 0 ) {
				# バックアップとして保存。
				$excelBook->SaveAs("C:\\Windows\\Temp\\xxxx$index");
			}
			$excelBook->Close(0);	# 終了。
		}
		$self->{excel}->{DisplayAlerts} = 1;
		$self->{excel}->Quit();	# Excel本体ごと終了。
	}
}

sub new() {
	tie my %mainHash, "Excel::hash";
	my $utf8 = find_encoding('UTF-8');
	my $shiftJIS = find_encoding('Shift-JIS');

	my $self = shift;
	my $switchOffice = shift;
	carp "第1引数にMicrosoft-Office製品の指定必須($switchOffice)。" unless $switchOffice;
	#my $subUserSpecOffice;

	Win32::OLE->Option(CP=>CP_UTF8);
	given ( $shiftJIS->encode("\L$switchOffice") ) {
		#when ('excel')	{ $switchOffice = 'Excel.Application' }
		#when ('word')	{ $switchOffice = 'Word.Application' }
		when ('excel')	{
				$switchOffice = 'Excel.Application';
				#$mainHash{excel} = Win32::OLE->new($switchOffice) or die "${switchOffice}が存在しない。";
				$mainHash{excel} = Win32::OLE->new('Excel.Application') or die "${switchOffice}が存在しない。";
				#Win32::OLE->new('Excel.Application') or die "${switchOffice}が存在しない。";
				#my $test = Win32::OLE->new('Excel.Application') or die "${switchOffice}が存在しない。";
				$mainHash{childexcel} = $mainHash{excel}->Workbooks->Add();
				#$mainHash{childexcel} = $test->Workbooks->Add();
				#$mainHash{activeWindow} = $mainHash{childexcel};
				#$mainHash{activePage} = $mainHash{activeWindow}->ActiveSheet;	Can't call method "ActiveSheet" on an undefined value at xxx.
				#$mainHash{activePage} = $mainHash{childexcel}->ActiveSheet;
				#say "ハッシュの中身：$mainHash{activeWindow}";
				#say "ハッシュの中身：$mainHash{childexcel}";
				#$mainHash{activePage} = $mainHash{activeWindow}->ActiveSheet;	Can't call method "ActiveSheet" on an undefined value at xxx.
				$mainHash{activePage} = $mainHash{activeWindow}->ActiveSheet;
			}
		when ('word')	{
				#$switchOffice = 'Word.Application';
				$mainHash{word} = Win32::OLE->new( 'Word.Application') or die "${switchOffice}が存在しない。";
				$mainHash{childword} = $mainHash{word}->Workbooks->Add()
				#$mainHash{activeWindow} = $mainHash{childword};
				#$mainHash{activePage} = $mainHash{activeWindow}->xxxx;
			}
		default	{
			#if( -f $shiftJIS->encode($switchOffice) and ref $self eq "Excel::main" ){
			if( -f $shiftJIS->encode($switchOffice) and ref $self eq "main" ){
			#	say "newによって、既存Excelブックを開く。";
			#	my $newBook = $self->newopen($switchOffice);
			#	my $newBook = $self->open($switchOffice);
			#	undef $switchOffice;
			#	return $newBook;
			#}
			#else{
			#if( -f $switchOffice ) {
				my $sjisFilename =  $shiftJIS->encode($switchOffice);
				my $sjisDirFilename = File::Spec->rel2abs( $sjisFilename );	# Path取得。
				my $utf8DirFilename = File::Spec->rel2abs( $switchOffice );	# Path取得。
				my $dirFilename;
				$dirFilename = $sjisDirFilename if( -f $sjisDirFilename );
				$dirFilename = $utf8DirFilename if( -f $utf8DirFilename );
#say "新規Excelブック開くぞぉ($dirFilename)。";
				if( $dirFilename ) {
					my $excel = $self->{excel};
					my $book = $self->{activeWindow};
					#$self->{childexcel} = $excel->Workbooks->Add({Template=>$dirFilename});
					#$book = $excel->Workbooks->Add({Template=>$dirFilename});
					$excel->Workbooks->Add({Template=>$dirFilename});	# これがやりたくて、プログラムを全面書き直した。
					#say "テンプレートとして開く($book)。" . $self->{excel}->ActiveWorkbook->{Name};
					#$self->{childexcel} = $book->Workbooks->Add({Template=>$dirFilename});
					#$self->{childexcel} = $book->Workbooks->Add->Template($dirFilename);
					#$self->{childexcel} = $book->Workbooks->Add->{Template}->($dirFilename);
					$self->{childexcel} = $self->{excel}->ActiveWorkbook;
					$self->{activePage} = $self->{activeWindow}->ActiveSheet;
				}
			}
			else{
				carp "MS-Office製品名を第1引数に指定すること($switchOffice)。";
				undef $switchOffice;
			}
		};
	};
	my $office;
	my $userSpecOffice;
	if( $switchOffice ) {
		$mainHash{switchOffice} = $switchOffice;
	}
#say $mainHash{excel} . "	←☆データが入っているか？";	# 入っていない。
#say $self->{excel} . "	←☆データが入っているか？";	# エラーになる。
#say $self . "	←☆これは何？";
#say "ハッシュにOffice名を入れたか？$mainHash{switchOffice}($switchOffice)";
	if( $switchOffice ) {
		#$office = Win32::OLE->new($switchOffice) or die "${switchOffice}が存在しない。";
		#$userSpecOffice = $office->Workbooks->Add();	# 新規Excelブック作成。
	}
	#elsif( $self->{object} ) {
	#elsif( $mainHash{excel} ) {
	elsif( $self->{excel} ) {
say "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa";
		# Excelオブジェクトが開いている前提になる。
		#$switchOffice = $self->{office};	# Office名称。
		#$office = $self->{object};
		#$userSpecOffice = $self->{object}->Workbooks->Add();	# 子オブジェクト新規生成。
		#$mainHash{childexcel} = $mainHash{excel}->Workbooks->Add();
		$self->{childexcel} = $self->{excel}->Workbooks->Add();
		#$mainHash{activeWindow} = $mainHash{childexcel}->[($#{$mainHash{childexcel}}+1)];	# 上記格納したオブジェクトの取り出し。
		#$self->{activeWindow} = $self->{childexcel}->[($#{$self->{childexcel}})];	# 上記格納したオブジェクトの取り出し。
#say "アクティブブック名：" . $mainHash{activeWindow}->{Name};
		#$mainHash{activePage} = $mainHash{activeWindow}->ActiveSheet;
		$self->{activePage} = $self->{activeWindow}->ActiveSheet;
#say "アクティブブック名：" . $self->{activeWindow}->{Name};
#say "アクティブシート名：" . $self->{activePage}->{Name};
	}
	else{
		return "";
	}

	#my $data = {
	#		office => $switchOffice,	# Office名称のみ。
	#		object => $office,	# 親オブジェクト
	#		userSpecOffice => undef,	# 子オブジェクトたち。
	#		filename => undef,	# 使わない方がいい。
	#		fullFilename => undef,	# 使わない方がいい。
	#		#subUserSpecOffice => $subUserSpecOffice,
	#		subUserSpecOffice => $userSpecOffice,	# 子オブジェクト。
	#	};
	#$data->{filename} = $data->{object}->{Application}->{Version};
	#$data->{fullFilename} = $data->{object}->Path;

	$self = ref($self) || $self;
	#bless $data, $self	# インスタンス生成
	bless \%mainHash, $self	# インスタンス生成
}

sub open() {
	my $utf8 = find_encoding('UTF-8');
	my $shiftJIS = find_encoding('Shift-JIS');

	my $self = shift;
	my $filename = shift;

	my $userSpecObject;
#	if( $self eq "Excel::main" ) {
#		carp "インスタンス生成後に呼び出すこと。";
#		return "";
#	}
#	elsif( $self->{subUserSpecOffice} ) {
#	if( $self->{subUserSpecOffice} ) {
#		$userSpecObject = $self->{subUserSpecOffice};
#	}
#	else{
#		$userSpecObject = $self->{object};
#	}

	#my $switchOffice = $self->{office};	# 各Office製品ごとに振り分けるための一時変数(オブジェクト指向に反しているように思うが・・・)。
	my $switchOffice = $self->{switchOffice};
	if( $filename ) {
		# 引数がある場合の処理。
		my $sjisFilename =  $shiftJIS->encode($filename);
		my $sjisDirFilename = File::Spec->rel2abs( $sjisFilename );	# Path取得。
		my $utf8DirFilename = File::Spec->rel2abs( $filename );	# Path取得。
		my $dirFilename;
		$dirFilename = $sjisDirFilename if( -f $sjisDirFilename );
		$dirFilename = $utf8DirFilename if( -f $utf8DirFilename );
		#if( -f $dirFilename ) {	# ここのファイル確認はだいぶ間抜けなことをしている(重複になっているため削除が必要)。
		if( $dirFilename ) {
#			say "ファイル有り($dirFilename)。";
			given ( $shiftJIS->encode("\L$switchOffice") ) {	# specification　要は、ユーザが指定したExcelを起動する。
				#	親オブジェクトからファイルを開く必要がある。
				when (/excel/)	{
						$self->{childexcel} = $self->{excel}->Workbooks->Open( $dirFilename );
						$self->{activePage} = $self->{activeWindow}->ActiveSheet;
					}
				when (/word/)	{ $self->{childword} = $self->{word}->Documents->Open( $dirFilename ); }
				when (/access/)	{ carp "起動方法を調べること($switchOffice)。" }
				when (/powerpoint/)	{ carp "起動方法を調べること($switchOffice)。" }
				when (/outlook/)	{ carp "起動方法を調べること($switchOffice)。" }
				when (/onenote/)	{ carp "利用不可？($switchOffice)。" }
				when (/publisher/)	{ carp "起動方法を調べること($switchOffice)。" }
				when (/visio/)	{ carp "起動方法を調べること($switchOffice)。" }
				when (/project/)	{ carp "起動方法を調べること($switchOffice)。" }
				default	{ carp "不正な引数($switchOffice)。"; return "" };
			};
		}
	}
	else{
		# 引数がない場合、指定のOfficeを新規起動する。
		given ( $shiftJIS->encode("\L$switchOffice") ) {	# specification　要は、ユーザが指定したOfficeを新規起動する。
			when (/excel/)	{
				$self->{childexcel} = $self->{excel}->Workbooks->Add();	# 親から子オブジェクト生成。
				$self->{activePage} = $self->{activeWindow}->ActiveSheet;
				#$userSpecObject = $self->{object}->Workbooks->Add();	# 親から子オブジェクト生成。
				#if( $self->{userSpecOffice} ) {
				#if( $userSpecObject ) {
				#	# すでにExcelファイルを開いている場合、オブジェクトを返す。
				#	#my $book = $self->{object}->Workbooks->Add();
				#	#say "新規ブック($book)⇒" . $book->excelBookname;
				#	#say "アクティブシート⇒" . $book->ActiveSheet->{Name};
				#	#return $book;
				#	#return $self->{object}->Workbooks->Add();
				#	return $userSpecObject->Workbooks->Add();
				#}
				#else{
				#	# 空の場合に、代入する。
				#	$userSpecObject = $userSpecObject->Workbooks->Add(1);
				#}
			}
			#when (/word/)	{ $self->{userSpecOffice} = $self->{object}->Documents->Add(); }
			when (/word/)	{ $self->{childword} = $userSpecObject->Documents->Add(); }
			when (/access/)	{ carp "利用方法を調べること($switchOffice)。" }
			when (/powerpoint/)	{ carp "利用方法を調べること($switchOffice)。" }
			when (/outlook/)	{ carp "利用方法を調べること($switchOffice)。" }
			when (/onenote/)	{ carp "利用不可？($switchOffice)。" }
			when (/publisher/)	{ carp "利用方法を調べること($switchOffice)。" }
			when (/visio/)	{ carp "利用方法を調べること($switchOffice)。" }
			when (/project/)	{ carp "利用方法を調べること($switchOffice)。" }
			default	{ carp "新規作成失敗($switchOffice)。"; return "" };
		};
	}

	#$self->{object}->{Visible} = -1;	# 可視状態。
	#$self = ref($self) || $self;
	#bless $data, $self	# インスタンス生成
}

#sub save() {
#	my $utf8 = find_encoding('UTF-8');
#	my $shiftJIS = find_encoding('Shift-JIS');
#
#	my $self = shift;
#	my $filename = shift;
#	my $excel = $self->{object};
#	my $book = $self->{subUserSpecOffice};
#
#	$excel->{DisplayAlerts} = 0;	# 上書き保存の問い合わせをせずに上書く。
#
#	if( $filename ) {
#		$filename =  $shiftJIS->encode($filename);
#		my $dirFilename = File::Spec->rel2abs( $filename );	# Path取得。
#		$book->SaveAs($dirFilename);	# 別名保存。
#	}
#	else{
#		$book->Save();	# 上書き保存。
#	}
#	$excel->{DisplayAlerts} = 1;
#}

my $sheetcopy = sub {
	# Excelシートを複製する。
	my $self = shift;
	my $activeSheetname = shift;
	my $copysheet = shift;
	my $flag = shift;

	my $book = $self->{activeWindow};

say "第1引数：$activeSheetname --> 第2引数：$copysheet --> 第3引数：$flag";
	if( ref $activeSheetname eq 'ARRAY' and $flag and $copysheet ) {
		# 複数シートの移動。
		$book->Sheets($activeSheetname)->Copy({ $flag=>$copysheet });
	}
	elsif( $flag and $copysheet ) {
		# 通常移動。
		$book->Sheets("$activeSheetname->{Name}")->Copy({ $flag=>$copysheet });
say "sheetmove変数関数のブック名：$book->{Name}($activeSheetname->{Name})(フラグ：$flag)(copysheet：$copysheet)(アクティブシート：" . $self->{activeWindow}->ActiveSheet->{Name} . ")";
	}
	else{
		# 新規Excelブックにコピー。
		$book->Sheets("$activeSheetname->{Name}")->Copy();
	}
};


my $sheetmove = sub {
	# Excelシートを移動する。
	my $self = shift;
	my $activeSheetname = shift;
	my $movesheet = shift;
	my $flag = shift;

	my $book = $self->{activeWindow};

	#$book->Worksheets("$activeSheetname->{Name}")->Move({ $flag=>$movesheet });
	#$book->Worksheets(1)->Move({ $flag=>$movesheet });
	#$book->Worksheets(1)->Move();
say "第1引数：$activeSheetname --> 第2引数：$movesheet --> 第3引数：$flag";
	if( ref $activeSheetname eq 'ARRAY' and $flag and $movesheet ) {
		# 複数シートの移動。
		$book->Sheets($activeSheetname)->Move({ $flag=>$movesheet });
	}
	elsif( $flag and $movesheet ) {
		# 通常移動。
		$book->Sheets("$activeSheetname->{Name}")->Move({ $flag=>$movesheet });
		#$book->Sheets($activeSheetname)->Move({ $flag=>$movesheet });
		#$book->Sheets(6)->Move({ $flag=>$movesheet });
		#$book->Worksheets("$activeSheetname->{Name}")->Move({ $flag=>$movesheet });
		#$book->Worksheets(6)->Move({ $flag=>$movesheet });
		#$book->Sheets("SheetC")->Move({ Before=>'Sheet7' });
		#$self->{activeWindow}->Sheets("SheetC")->Move({ Before=>'Sheet7' });
		#$self->{activeWindow}->ActiveSheet->Move({ Before=>'Sheet7' });
		#$self->{activeWindow}->ActiveSheet->Move();	# 成功した。
		#$self->{activeWindow}->ActiveSheet->Move({ Before=>Sheets->(2) });
#say "sheetmove変数関数のブック名：$book->{Name}($activeSheetname->{Name})(フラグ：$flag)(movesheet：$movesheet)(アクティブシート：" . $self->{activeWindow}->ActiveSheet->{Name} . ")";
		#$book->Worksheets("$activeSheetname->{Name}")->Move({ $flag=>$movesheet });
		#$self->{excel}->ActiveWindow->SelectedSheets("$activeSheetname->{Name}")->Move({ $flag=>$movesheet });	err
		#$book->ActiveWindow->SelectedSheets("$activeSheetname->{Name}")->Move({ $flag=>$movesheet });	err
		#$book->Windows->SelectedSheets->Move({ $flag=>$movesheet });
	}
	else{
		# 新規Excelブックに移動。
		$book->Sheets("$activeSheetname->{Name}")->Move();
	}
	#$book->Windows("$activeSheetname->{Name}")->SelectedSheets->Move();
	#$book->Windows("$activeSheetname->{Name}")->SelectedSheets->Move();
	#$book->Windows->SelectedSheets("$activeSheetname->{Name}")->Move();
};

my $sheetdelete = sub {
	my $self = shift;
	my $deletesheet = shift;
	my $flag = shift;
	my $book = $self->{activeWindow};

	$book->Worksheets("$deletesheet->{Name}")->Delete();
};

sub booksname() {
	# 開いているブック名一覧を取得する。
	my $utf8 = find_encoding('UTF-8');
	my $shiftJIS = find_encoding('Shift-JIS');

	my $self = shift;
	my $excels = $self->{childexcel};

	my @books;
	foreach my $book ( @$excels ) {
		push @books, $book->{Name};
	}
	return @books
}

sub sheetsname() {
	# アクティブExcelブックのシート一覧を取得する。
	my $utf8 = find_encoding('UTF-8');
	my $shiftJIS = find_encoding('Shift-JIS');

	my $self = shift;
	my $book = $self->{activeWindow};
	my @sheets = map{$_->{Name}} in $book->Worksheets();

	return @sheets
}

sub bookname() {
	# アクティブExcelブック(ファイル)名を取得する。
	my $utf8 = find_encoding('UTF-8');
	my $shiftJIS = find_encoding('Shift-JIS');

	my $self = shift;
	my $book = $self->{activeWindow};

	my $bookname = $shiftJIS->encode($book->{Name});
	$bookname = $shiftJIS->decode(File::Spec->rel2abs( $bookname ));	# フルPath取得(開いているExcelファイル名)。
	my ($volume, $directories, $file) = File::Spec->splitpath( $bookname );
	my @dirfileParts = File::Spec->splitdir( $bookname );	# Pathを細かく分割。
	my $path = File::Spec->catdir($volume, $directories);	# Pathの結合。
	my $volumelen = length($volume);	# ドライブ名の長さを取得。
	my $split = substr($path, $volumelen, 1);	# 区切り文字の取得。
	for( my $ii=0; scalar @dirfileParts-1 > $ii; $ii++ ) {
		# 配列内容の末尾に区切り文字を付与したい。
		$dirfileParts[$ii] .= $split;
	}
	pop @dirfileParts;
	my @filesplit = split /\./, $file;
	push @dirfileParts, $filesplit[0];	# ファイル名。
	for( my $ii=1; scalar @filesplit > $ii; $ii++ ) {
		push @dirfileParts, ".$filesplit[$ii]";
	}
	$bookname = $file;

	return @dirfileParts if wantarray();
	return $bookname if defined(wantarray());
}

sub activeBook() {
	my $utf8 = find_encoding('UTF-8');
	my $shiftJIS = find_encoding('Shift-JIS');

	my $self = shift;

	return $self->{activeWindow}
}

sub sheetname() {
	my $utf8 = find_encoding('UTF-8');
	my $shiftJIS = find_encoding('Shift-JIS');

	my $self = shift;
	my $book = $self->{activeWindow};
	my $sheet = $self->{activePage};
#say "sheetname関数内のBook：$book->{Name}";
	#my $sheetname = $book->ActiveSheet->{Name};
	my $sheetname = $sheet->{Name};

	return $sheetname
}

sub activeSheet() {
	my $utf8 = find_encoding('UTF-8');
	my $shiftJIS = find_encoding('Shift-JIS');

	my $self = shift;
	my $book = $self->{activeWindow};
	say "シート名：". $book->ActiveSheet->{Name};

	return $book->ActiveSheet
}

sub exchangeBook() {
	# アクティブブックの切り替え。
	my $utf8 = find_encoding('UTF-8');
	my $shiftJIS = find_encoding('Shift-JIS');

	my $self = shift;
	my $bookname = shift;	# 引数として受取(この引数のブックに切り替える)。
	unless( defined $bookname ) {
		carp "引数必須(切り替えるブック名を指定すること)。";
		return
	}

	my $excels = $self->{childexcel};
	my $activeBook = $self->{activeWindow};	# いちおうバックアップ。
	$self->{activeWindow} = "";
	foreach my $book ( @$excels ) {
#say "開いているブック名：$book->{Name}";
		if( $bookname eq $book->{Name} ) {
			$self->{activeWindow} = $book;
#say "引数として受け取ったブック名：$bookname";
			last;
		}
	}
	if( defined $self->{activeWindow} and $bookname =~ /\d+/ ) {
		# 上記のブック名がなく、渡された引数が数字の場合、シート番号と判断する。
#say "シート変更後の名前：" . $activeBook->{Name};
		my $sheetCount = $activeBook->sheetsname();
		if( $bookname >= $sheetCount ) {
#say 'aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa';
			$self->{activeWindow} = $self->{childexcel}->[$bookname];
		}
		else{
			$self->{activeWindow} = $activeBook;
			carp "存在しないシート名を指定している($bookname)。";
			return "";
		}
	}
#	say "$self->{activeWindow}	←☆中身はあるか？";

	#return $excelObject	# ブックオブジェクトを返す。
	return $self->{activeWindow}
}

sub exchangeSheet() {
	# アクティブシートの切り替え。
	my $utf8 = find_encoding('UTF-8');
	my $shiftJIS = find_encoding('Shift-JIS');

	my $self = shift;
	my $sheetname = shift;	# 引数として受取(この引数のシートに切り替える)。
	unless( defined $sheetname ) {
		carp "引数必須(切り替えるシート名を指定すること)。";
		my $book = $self->{activeWindow};
		return ""
	}

	my $book = $self->{activeWindow};
	my @sheets = $self->sheetsname();
	#my @sheets = $book->Sheets;
#say "シート名一覧：@sheets($sheets[0])";# . $sheets[0]->{Name};
	#foreach my $sheet ( @sheets ) {
	my $activeSheet;
	while( my( $index, $sheet ) = each @sheets ) {
		if( $sheetname eq $sheet ) {
#say "シート名$index：$sheet ---> " . $self->{childexcel}->[$index]->{Name};
#say "シート名$index：$sheet ---> " . $book->Application->ThisWorkbook($index+1);
#say "シート名$index：$sheet ---> " . $book->ThisWorkbook($index+1);
#say "シート名$index：$sheet ---> " . $book->Worksheets($index+1)->{Name};
			$self->{activeWindow}->Worksheets($index+1)->Select;	# 選択したシートをアクティブにする。
			$self->{activePage} = $book->Worksheets($index+1);	# 選択したシートオブジェクトを別途保存する。
			$activeSheet = $self->{activePage};
			last;
		}
	}
	unless( $activeSheet ) {
		carp "指定シートが存在しない($sheetname)。";
		return "";
	}

	return $activeSheet	# シートオブジェクトを返す。
}

sub save() {
	# 子オブジェクトを保存する。
	#	todo: できることならば、アクティブブック以外の保存も考慮したい。
	my $utf8 = find_encoding('UTF-8');
	my $shiftJIS = find_encoding('Shift-JIS');

	my $self = shift;
	my $filename = shift;
	my $book = $self->{activeWindow};	# アクティブブックを保存する。

	$self->{excel}->{DisplayAlerts} = 0;	# 上書き保存の問い合わせをせずに上書く。
	if( $filename ) {
		# 相対パスで指定する。
		$filename =  $shiftJIS->encode($filename);
		my $dirFilename = File::Spec->rel2abs( $filename );	# Path取得。
		$book->SaveAs($dirFilename);	# 別名保存。
	}
	else{
		$book->Save();	# 上書き保存。
	}
	$self->{excel}->{DisplayAlerts} = 1;
}

sub close {
	# 問答無用で終了する(保存しない)。
	my $utf8 = find_encoding('UTF-8');
	my $shiftJIS = find_encoding('Shift-JIS');

	my $self = shift;
	my $childOffice = $self->{activeWindow};

	if( Win32::OLE->LastError() ) {
		my $errMas = $utf8->decode(Win32::OLE->LastError());
		# ファイル名(Path含む)が文字化けしてしまう(困る)。
		say "<$errMas>"
	}

	my $switchOffice = $self->{switchOffice};
	given ( $shiftJIS->encode("\L$switchOffice") ) {	# specification　要は、ユーザが指定したOfficeを終了する。
		when (/excel/)	{
			my @books = $self->booksname();
			my $activebook = $self->bookname();
			$self->{excel}->{DisplayAlerts} = 0;
			if( $childOffice->{Saved} == 0 ) {
				$childOffice->SaveAs("C:\\Windows\\Temp\\yyyy");	# バックアップ。
			}
			$childOffice->Close(0);	# 保存せずに終了する。
			$self->{excel}->{DisplayAlerts} = 0;
			#foreach my $book ( @books ) {
			while( my($index, $book) = each @books ) {
				if( $activebook eq $book ) {
#say "アクティブブック名などなどなど：$activebook(" . ($index - 1) . ")@books";
					if( $index-1 >= 0 ) {
						$self->{activeWindow} = $self->exchangeBook($index-1);	# 複数開いているブックから1つ新しく開いたブックをアクティブにする。
#say "シート名：". $self->{activeWindow}->{Name};
						$self->{activePage} = $self->activeSheet();
						splice @{$self->{childexcel}}, $index, 1;	# 配列要素自体を削除(現在1つのみ削除する)。
						#say "@{$self->{childexcel}}" . "←☆配列リファレンスを想定している($index)";
						#say ${$self->{childexcel}}[0]->{Name}. "←☆";
					}
					else {
						$self->{activeWindow} = $self->{excel};
						$self->{activePage} = "Excelオブジェクトそのもの";
						carp "他に開いているExcelブックはない。";
					}
				}
			}
		}
		when (/word/)	{ $childOffice->ActiveWindow->Close(); }
		when (/access/)	{ say "close方法を調べること($switchOffice)。"; }
		when (/powerpoint/)	{ say "close方法を調べること($switchOffice)。"; }
		when (/outlook/)	{ say "close方法を調べること($switchOffice)。"; }
		when (/onenote/)	{ carp "close失敗？($switchOffice)。" }
		when (/publisher/)	{ say "close方法を調べること($switchOffice)。"; }
		when (/visio/)	{ say "close方法を調べること($switchOffice)。"; }
		when (/project/)	{ say "close方法を調べること($switchOffice)。"; }
		default	{ carp "close失敗($switchOffice)。" };
	};
}

sub quit {
	# 問答無用で終了するため、編集していない場合、それらが破棄される。
	my $utf8 = find_encoding('UTF-8');
	my $shiftJIS = find_encoding('Shift-JIS');

	my $self = shift;
	my $childOffice = $self->{activeWindow};

	if( Win32::OLE->LastError() ) {
		my $errMas = $utf8->decode(Win32::OLE->LastError());
		# ファイル名(Path含む)が文字化けしてしまう(困る)。
		say "<$errMas>"
	}

	my $switchOffice = $self->{switchOffice};
	given ( $shiftJIS->encode("\L$switchOffice") ) {	# specification　要は、ユーザが指定したOfficeを終了する。
		when (/excel/)	{	# DESTROYメソッドと同じ。
			$self->{excel}->{DisplayAlerts} = 0;
			my $childExcel = $self->{childexcel};	# エクセルとして開いているブックオブジェクトの取得。
			while( my( $index, $excelBook ) = each @$childExcel ) {
				if( $excelBook->{Saved} == 0 ) {
					$excelBook->SaveAs("C:\\Windows\\Temp\\zzzz$index");	# バックアップ。
				}
				$excelBook->Close(0);	# 終了。
			}
			$self->{excel}->{DisplayAlerts} = 1;
			$self->{excel}->Quit();	# Excel本体ごと終了。
		}
		when (/word/)	{ $childOffice->ActiveWindow->Close(); }
		when (/access/)	{ say "close方法を調べること($switchOffice)。"; }
		when (/powerpoint/)	{ say "close方法を調べること($switchOffice)。"; }
		when (/outlook/)	{ say "close方法を調べること($switchOffice)。"; }
		when (/onenote/)	{ carp "close失敗？($switchOffice)。" }
		when (/publisher/)	{ say "close方法を調べること($switchOffice)。"; }
		when (/visio/)	{ say "close方法を調べること($switchOffice)。"; }
		when (/project/)	{ say "close方法を調べること($switchOffice)。"; }
		default	{ carp "close失敗($switchOffice)。" };
	};
}

sub sheetcopy() {
	# まだ未完成。	todo: 完成させる。










	# 第1引数：コピー対象のシート。
	# 第2引数：コピー先のシート。
	# 第3引数：第2引数の前後のどちらかの指定(もしくは先頭か末尾)。
	# 引数がない場合、指定のシートを別ブックにコピーする。
	my $utf8 = find_encoding('UTF-8');
	my $shiftJIS = find_encoding('Shift-JIS');

	my $self = shift;
	my $arg1 = shift;
	my $arg2 = shift;
	my $arg3 = shift;
	my @arg = ($arg1, $arg2, $arg3);	# 引数チェック(移動指定の確認)。
	my $book = $self->{activeWindow};

	unless( defined $arg1 ) {
		# 引数がない場合、アクティブシートを新規Excelブックに移動する。
		my $activeBook = $self->bookObject();
		my $activeSheet = $self->sheetname;
		my $copysheet = $self->sheetObject();	# アクティブExcelブックのシートオブジェクトを取得

		$sheetcopy->($self, $copysheet);

		$self->{childexcel} = $self->{excel}->ActiveWorkbook;
		$self->{activePage} = $self->{childexcel}->[($#{$self->{childexcel}})];

		return $activeBook;
	}

	# 以降は、引数が存在する前提の処理。
	my $argIndex;
	my $argValue;
	my $reg = qr/(?<fm>first)|(?<bm>before|前|左)|(?<am>after|後|右)|(?<lm>last)/i;	# 移動先の指定確認。
	while( ($argIndex, $argValue) = each @arg ) {
		if( $argValue =~ $reg ) {
			# 引数に移動指定が含まれていることになる。
			$reg = "$+{bm}$+{am}$+{fm}$+{lm}";
			last;
		}
	}
	if( "$argValue" eq "$reg" ) {
		$argValue = "Before";
	}
	elsif( "$argValue" eq "$reg" ) {
		$argValue = "After";
	}
	elsif( "$argValue" eq "$reg" ) {
		# 先頭に移動。
		$argValue = "Before";
	}
	elsif( "$argValue" eq "$reg" ) {
		# 後尾に移動。
		$argValue = "After";
	}
	elsif( $arg3 ) {
		carp "第3引数指定不正($arg3)($reg)";
		return ""
	}

	my $flag = $arg2;	# こんな代入方法はバグの元。	todo: 削除。
	my $copysheet;
	my $newsheet;

	if( $argIndex == 2 and $argValue ) {
		# 第3引数に移動指定が存在する。
		my @tmpsheets;
		my @sheets;
		if( ref $arg1 eq 'ARRAY' ) {
			# 配列の場合、中身を確認する。
			@sheets = $self->sheetsname();	# 全シート取得。
			while( my($index, $value) = each @sheets ) {
				if( $arg1->[$index] eq $value ) {
					push @tmpsheets, $value;
				}
			}
			$copysheet = \@tmpsheets;
			if( scalar @tmpsheets <= 0 ) {
				# 配列内容をシート番号扱い。
				my @sortarg1 = sort {$a <=> $b} @$arg1;
				if( $sortarg1[-1] <= scalar @sheets and scalar @tmpsheets <= scalar @sheets and $sortarg1[-1] =~ /\d+/ ) {
					#	その条件1：移動対象シートが存在しないこと。
					#	その条件2：配列最後の数字が全シート数より等しいか小さいこと。
					#	その条件3：移動対象シートが全シートより等しいか小さいこと。
					#	その条件4：配列最後の数字が数字であること。
					$copysheet = $arg1;
				}
			}
			if( scalar @tmpsheets == scalar @sheets ) {
				# 配列内容が全シートの場合、新規ブックに移動する(正確にはコピー後ブックを閉じる)。
			}
			else{
				# そうでなければ、複数シートを新規Excelブックに移動する。
				undef $newsheet;
				undef $flag;
			}
		}
		elsif( $arg1 =~ /HASH/ ) {
			# 通常のシート指定だと判断する。
			$copysheet = $arg1;
		}
		elsif( $arg1 ) {
			# 直接のシート名指定だと判断する。
			$copysheet = $self->sheetObject($arg1);
			if( $copysheet ) {
				carp "存在しないシート名(第1引数：$arg1)(" . $self->bookname() . ")。";
				return ""
			}
		}
		if( ref $arg2 eq 'ARRAY' ) {
			# 配列の場合、異常と判断する。
			carp "第2引数は複数シートを受け付けない(奇天烈な終了)。";
			return ""
		}
		elsif( $arg2 =~ /HASH/ ) {
			# 通常のシート指定だと判断する。
			$newsheet = $arg2;
		}
		elsif( $arg2 ) {
			# 直接のシート名指定だと判断する。
			$newsheet = $self->sheetObject($arg2);
			unless( $newsheet ) {
				carp "存在しないシート名(第2引数：$arg2)(" . $self->bookname() . ")。";
				return ""
			}
		}
		$flag = $argValue;
		$sheetcopy->($self, $copysheet, $newsheet, $flag)
	}
	elsif( $argValue ) {
		# ここは、移動指定が存在する前提の処理になる(第3引数への移動指定を除く)。
		#	※引数値が文字列だからこそ判定できた。
		my @sheets = $self->sheetsname();	# 全シート取得。
		foreach my $sheetname ( @sheets ) {
			if( $argValue eq $sheetname ) {
				undef $argIndex;	# シート名とかぶる。
				last;
			}
		}
		if( $argIndex == 0 ) {
			# 第1引数に移動指定が存在する。
			$copysheet = $self->sheetObject();	# アクティブシートを移動させる。
			if( "\L$argValue" eq "$+{bm}" ) {
				# 前指定の場合の移動先シート取得。
				$newsheet = $book->ActiveSheet->{Previous};
			}
			elsif( "\L$argValue" eq "$+{am}" ) {
				# 後指定の場合の移動先シート取得。
				$newsheet = $book->ActiveSheet->{Next};
			}
			$flag = $argValue;
		}
		elsif( $argIndex == 1 ) {
			# 第2引数に移動指定が存在する。
			if( ref $arg1 eq 'ARRAY') {
				# 配列の場合、配列を動かす。
				$copysheet = $arg1;
				$newsheet = $self->sheetObject();	# アクティブシートに移動させる。
			}
			else{
				$copysheet = $self->sheetObject();	# アクティブシートを移動させる。
				$newsheet = $arg1;
			}
			$flag = $argValue;
		}
		else{
			# 移動指定取り消し。
			if( $arg1 ) {
				# 第1引数のみ存在する(シート名として)。
				$copysheet = $self->sheetObject();	# アクティブシートを移動させる。
				$newsheet = $arg1;
			}
			elsif( $arg2 ) {
				# 第2引数がシート名。
				$copysheet = $arg1;
				$newsheet = $arg2;
			}
			else{
				carp "存在しないシート移動指定(奇天烈な終了)。";
				return ""
			}
			$flag = 'After';
		}
		$self->sheetcopy($copysheet, $newsheet, $flag)
	}
	else{
		# ここは、移動指定が存在しない前提の処理になる。
		#	※引数値が文字列ではない可能性があるため。
		if( $argIndex == 0 ) {
			# 第1引数に何かしらの引数が存在する。
			if( ref $arg1 eq 'ARRAY') {
				$copysheet = $arg1;
				undef $newsheet;
				undef $flag;
			}
			else{
				$copysheet = $self->sheetObject();	# アクティブシートを移動させる。
				$newsheet = $arg1;
				$flag = 'After';
			}
		}
		elsif( $argIndex == 1 ) {
			# 第2引数に何かしらの引数が存在する。
			$copysheet = $arg1;
			$newsheet = $arg2;
			$flag = 'After';
		}
		$self->sheetcopy($copysheet, $newsheet, $flag)
	}

	# 戻り値は、移動後のExcelオブジェクトを返す(この戻り値を取得しない場合、移動後のシートを扱うすべがなくなる)。
	#	シート移動メソッドとは異なる戻り値になるため、今回の戻り値は必ず受け取る必要がある。

}

#sub sheetmove() {
#	# 第1引数：どこに移動するかの指定。
#	# 第2引数：どのシートを移動するかの名称指定(シート名)。
#	# もしくは、
#	# 第1引数：どのシートを移動するかの番号指定(シート番号：左から1番右に1づつ増加)。
#	# 第2引数：どこに移動するかの指定。
#	# また、
#	# 引数がない場合、指定のシートを新規ブックに移動する。
#	my $utf8 = find_encoding('UTF-8');
#	my $shiftJIS = find_encoding('Shift-JIS');
#
#	my $self = shift;
#	my $arg1 = shift;
#	my $arg2 = shift;
#	my $arg3 = shift;
#	my $sortArg = shift;
#	my $excel = $self->{object};
#	my $book = $self->{subUserSpecOffice};
#
#	unless( defined $arg1 ) {
#		my @sheets = $self->sheetsname();	# 全シート名を取得。
#		my $activeSheet = $self->sheetname;
#		my $movesheet = $book->ActiveSheet;
#		my $tmp;
#		while( my( $index, $value ) = each @sheets ) {
#			if( "$activeSheet" eq "$value" and scalar @sheets > $index+1 ) {
#				# アクティブシート以降にもシートがある場合は、それを選ぶ。
#				$tmp = $self->exchangeSheet($sheets[$index+1]);	# アクティブシートを切り替える。
#			}
#			elsif( "$activeSheet" eq "$value" ) {
#				# アクティブシート以降にシートがない場合は、ひとつ手前を選ぶ。
#				$tmp = $self->exchangeSheet($sheets[$index-1]);	# アクティブシートを切り替える。
#			}
#		}
#
#		my $newbook = $self->new();
#		my $newsheet = $newbook->excelSheetObject();#	←☆やばいぞ。
#		$sheetmove->($self, $movesheet, $newsheet, 'After');
#		$self->exchangeSheet($tmp->{Name});	# アクティブシートを切り替える。
#
#		my @allSheets = $newbook->sheetsname();
#		my $activesheet = $newbook->sheetname();
#		foreach my $value ( @allSheets ) {
#			unless( "$activesheet" eq "$value") {
#				# 不要なシートを削除する。
#				$newbook->sheetdelete($value);
#			}
#		}
#
#		return $newbook;
#	}
#
#	my $movesheetref = ref $arg1;	# リファレンスかどうか。
#	my $movesheetref = ref $arg2;	# リファレンスかどうか。
#	if( $arg1 =~ /(?:\d+)/ and "\L$arg2" =~ /(?<fm>first)|(?<bm>before|前|左)|(?<am>after|後|右)|(?<lm>last)/ ) {
#		my $flag;
#		my @sheets = $self->sheetsname();	# 全シート名を取得。
#		my $movesheet = $book->Worksheets($sheets[($arg1-1)]);
#		unless( $movesheet ) {
#			carp "存在しないシート番号を指定している($arg1)。";
#			return
#		}
#
#		if( "\L$arg2" eq "$+{bm}" ) {
#			$flag = "Before";
#		}
#		elsif( "\L$arg2" eq "$+{am}" ) {
#			$flag = "After";
#		}
#		elsif( "\L$arg2" eq "$+{fm}" ) {
#			# 先頭に移動。
#			$movesheet = $book->Worksheets(1);
#			$flag = "Before";
#		}
#		elsif( "\L$arg2" eq "$+{lm}" ) {
#			# 後尾に移動。
#			$movesheet = $book->Worksheets(scalar @sheets);
#			$flag = "After";
#		}
#		$sheetmove->($self, $book->ActiveSheet, $movesheet, $flag );
#		return $movesheet
#	}
#	elsif( "\L$arg1" =~ /(?<fm>first)|(?<bm>before|前|左)|(?<am>after|後|右)|(?<lm>last)/ and ref $arg2 eq 'Win32::OLE' and ref $arg3 eq 'Win32::OLE' ) {
#		# 第1引数が移動先指定。
#		# 第2引数は移動元のExcelブックシートオブジェクト。
#		# 第3引数に、移動先のExcelブックシートオブジェクト。
#		my $homeBook = $book->ActiveSheet->{Next};
#		unless( $homeBook ) {
#			$homeBook = $book->ActiveSheet->{Previous};
#		}
#		unless( $homeBook ) {
#			carp "シート移動の条件が未達成。";
#			return ""
#		}
#		my $flag;
#		if( "\L$arg1" eq "$+{bm}" ) {
#			$flag = "Before";
#		}
#		elsif( "\L$arg1" eq "$+{am}" ) {
#			$flag = "After";
#		}
#		else{
#			carp "現在未対応場所を指定している($arg2)。";
#			return
#		}
#		$sheetmove->($self, $arg2, $arg3, $flag );
#		$homeBook->excelSheetActive();#	←☆やばいぞ。
#
#		return
#	}
#	#elsif( "\L$arg1" =~ /(?<fm>first)|(?<bm>before|前|左)|(?<am>after|後|右)|(?<lm>last)/ and ref $arg2 eq 'Win32::OLE' ) {
#	#	carp "この形式では現在対応できない(私の技術力不足)。";
#	#	return "";
#	#	# 第1引数が移動先指定。
#	#	# 第2引数に、移動先のExcelブックシートオブジェクト。
#	#	my $activeSheet = $book->ActiveSheet->{Name};
#	#	my $moveSheet = $book->ActiveSheet;
#	#	my @allSheet = $self->excelSheetsname;
#	#	my $homeBook = $book->ActiveSheet->{Next};
#	#	unless( $homeBook ) {
#	#		$homeBook = $book->ActiveSheet->{Previous};
#	#	}
#	#	unless( $homeBook ) {
#	#		carp "シート移動の条件が未達成。";
#	#		return ""
#	#	}
#	#	my $flag;
#	#	if( "\L$arg1" eq "$+{bm}" ) {
#	#		$flag = "Before";
#	#	}
#	#	elsif( "\L$arg1" eq "$+{am}" ) {
#	#		$flag = "After";
#	#	}
#	#	else{
#	#		carp "現在未対応場所を指定している($arg2)。";
#	#		return
#	#	}
#	#	$excelSheetMove->($self, $moveSheet, $arg2, $flag );
#	#	$homeBook->excelSheetActive();#	←☆やばいぞ。
#
#	#	return
#	#}
#	elsif( $arg2 and "\L$arg1" =~ /(?<fm>first)|(?<bm>before|前|左)|(?<am>after|後|右)|(?<lm>last)/ ) {
#		# 第2引数をシート名だと判断し、第1引数を移動場所と判断する。
#		my @sheets = $self->sheetsname();	# 全シート名を取得。
#		my $movesheet;
#		while( my( $index, $value ) = each @sheets ) {
#			if( "$value" eq "$arg2" ) {
#				$movesheet = $self->sheetmove($index+1, $arg1);
#				last;
#			}
#		}
#		return $movesheet
#	}
#	elsif( ref $arg1 eq 'ARRAY' and $arg2 and "\L$arg3" =~ /(?<fm>first)|(?<bm>before|前|左)|(?<am>after|後|右)|(?<lm>last)/ ) {
#		# 第1引数が配列リファレンスの場合、複数シートを選択後に移動する(第1引数・第2引数ともにシート名)。
#		# ※配列のなかに存在しないシート名が含まれる場合は、無視する。
#		my @sheets = $self->sheetsname();	# 全シート名を取得。
#		my @movingSource;	# 移動させるシート名
#		my $destination;	# 移動先基準のシート名
#		my @argSheetsname;
#		while( my($index, $value) = each @$arg1 ) {
#			if( "@sheets" =~ /$value/ ) {
#				# 正規表現を毎回実行させているため、むちゃくちゃ処理が遅くなっていることだろう。
#				push @movingSource, $value;
#			}
#		}
#		while( my( $index, $value ) = each @sheets ) {
#			if( "$value" eq "$arg2" ) {
#				$destination = $arg2;	# シートが存在する。
#				last;
#			}
#		}
#		if( defined $movingSource[0] and defined $destination ) {
#			# 値が存在する。
#		}
#		else{
#			carp "存在しないシート名を指定している(第1引数：@$arg1)(第2引数：$arg2)。";
#			return
#		}
#		$destination = $book->Worksheets($arg2);
#		$book->Worksheets(\@movingSource)->Select;
#		my $flag;
#		if( "\L$arg3" eq "$+{bm}" ) {
#			$flag = "Before";
#		}
#		elsif( "\L$arg3" eq "$+{am}" ) {
#			$flag = "After";
#		}
#		elsif( "\L$arg3" eq "$+{fm}" ) {
#			# 先頭に移動。
#			$destination = $book->Worksheets(1);
#			$flag = "Before";
#		}
#		elsif( "\L$arg3" eq "$+{lm}" ) {
#			# 後尾に移動。
#			$destination = $book->Worksheets(scalar @sheets);
#			$flag = "After";
#		}
#		$book->Worksheets(\@movingSource)->Move({ $flag=>$destination });
#
#		# 移動先のシートオブジェクトを返す(使い道はない)。
#		#	また、複数シートへの書き込みはできないため、何を考えようが使い道はない。
#		return $destination
#	}
#	elsif( ref $arg1 eq 'ARRAY' and ! defined $arg2 and ! defined $arg3 ) {
#		# 第1引数にのみ引数がある場合に限り、複数のシートを移動する。
#		my @sheets = $self->sheetsname();	# 全シート名を取得。
#		my @movingSource;	# 移動させるシート名
#		my $destination;	# 移動先基準のシート名
#		my @argSheetsname;
#		while( my($index, $value) = each @$arg1 ) {
#			if( "@sheets" =~ /$value/ ) {
#				# 正規表現を毎回実行させているため、むちゃくちゃ処理が遅くなっていることだろう。
#				push @movingSource, $value;
#			}
#		}
#		if( defined $movingSource[0] ) {
#			# 値が存在する。
#		}
#		else{
#			carp "存在しないシート名を指定している(第1引数：@$arg1)。";
#			return
#		}
#		$book->Worksheets(\@movingSource)->Select;
#		$book->Worksheets(\@movingSource)->Move();
#
#		# 移動先のExcelオブジェクトを返す(これを受け取らない場合、移動先のExcelを操作できない)。
#		return $destination
#	}
#	elsif( $arg1 and $arg2 and "\L$arg3" =~ /(?<fm>first)|(?<bm>before|前|左)|(?<am>after|後|右)|(?<lm>last)/ ) {
#		# 第1引数を基準となるシート名だと判断し、第2引数を移動先基準のシート名と判断する。
#		my @sheets = $self->sheetsname();	# 全シート名を取得。
#		my $movesheet;
#		my $movingSource;	# 移動させるシート名
#		my $destination;	# 移動先基準のシート名
#		while( my( $index, $value ) = each @sheets ) {
#			if( "$value" eq "$arg1" ) {
#				$movingSource = $value;	# シートが存在する。
#				last;
#			}
#		}
#		keys @sheets;	# eachでのイテレータリセット。
#		while( my( $index, $value ) = each @sheets ) {
#			if( "$value" eq "$arg2" ) {
#				$destination = $index+1;	# シートが存在する。
#				last;
#			}
#		}
#		if( defined $movingSource and defined $destination ) {
#			my $flag;
#			my $movesheet = $book->Worksheets($destination);
#			if( "\L$arg3" eq "$+{bm}" ) {
#				$flag = "Before";
#			}
#			elsif( "\L$arg3" eq "$+{am}" ) {
#				$flag = "After";
#			}
#			elsif( "\L$arg3" eq "$+{fm}" ) {
#				# 先頭に移動。
#				$movesheet = $book->Worksheets(1);
#				$flag = "Before";
#			}
#			elsif( "\L$arg3" eq "$+{lm}" ) {
#				# 後尾に移動。
#				$movesheet = $book->Worksheets(scalar @sheets);
#				$flag = "After";
#			}
#			$sheetmove->($self, $book->Worksheets($movingSource), $movesheet, $flag );
#		}
#		else{
#			carp "存在しないシート名を指定している(第1引数：$arg1)(第2引数：$arg2)。";
#			return;
#		}
#		return $movesheet
#	}
#
#	# 戻り値は、移動後のシートオブジェクトを返す(copyと違う)。
#}
sub sheetmove() {
	# 引数無し：アクティブシートを新規Excelブックに移動。
	# ーーー
	# 第1引数のみ：移動先のシートを受け取る(標準でこのシートの右側に移動する)。移動シートはアクティブシートになる。
	# ーーー
	# 第1引数：移動元シート
	# 第2引数：移動先シート or 移動指定
	# ーーー
	# 第1引数：移動元シート
	# 第2引数：移動先シート
	# 第3引数：移動指定
	my $utf8 = find_encoding('UTF-8');
	my $shiftJIS = find_encoding('Shift-JIS');

	my $self = shift;
	my $arg1 = shift;
	my $arg2 = shift;
	my $arg3 = shift;
	my @arg = ($arg1, $arg2, $arg3);	# 引数を配列にまとめる(直接引数を指定するのがいいか？)。
	my $book = $self->{activeWindow};
#say "sheetmove関数：$book->{Name}";

	unless( defined $arg1 ) {
		# 引数がない場合、アクティブシートを新規Excelブックに移動する。
		my $activeBook = $self->bookObject();
		my $activeSheet = $self->sheetname;
		#my $movesheet = $book->ActiveSheet;
		my $movesheet = $self->sheetObject();	# アクティブExcelブックのシートオブジェクトを取得

		#while( my( $index, $value ) = each @sheets ) {
		#	if( "$activeSheet" eq "$value" and scalar @sheets > $index+1 ) {
		#		# アクティブシート以降にもシートがある場合は、それを選ぶ。
		#		$tmp = $self->excelSheetActive($sheets[$index+1]);	# アクティブシートを切り替える。
		#		#say "1切り替え後のシート名：" . $tmp->{Name}
		#	}
		#	elsif( "$activeSheet" eq "$value" ) {
		#		# アクティブシート以降にシートがない場合は、ひとつ手前を選ぶ。
		#		$tmp = $self->excelSheetActive($sheets[$index-1]);	# アクティブシートを切り替える。
		#		#say "2切り替え後のシート名：" . $tmp->{Name}
		#	}
		#}

		#my $newbook = $self->new();
		#my $newsheet = $newbook->sheetObject();	# 新しいExcelブックのシートオブジェクトを取得
		#$sheetmove->($self, $movesheet, $newsheet, 'After');
		#$sheetmove->($self, $movesheet, $newsheet);
		#$book->Worksheets("$activeSheetname->{Name}")->Move({ $flag=>$movesheet });
		#$sheetmove->($self, $movesheet);
#say "親オブジェクト：" . $movesheet->Parent()->{Name};
		$sheetmove->($self, $movesheet);
		#if( $sheets > 1 ) {
		#	# シート数が1枚以上ある場合に移動する。
		#	$activeBook->Sheets("$activeSheet")->Move({ 'After'=>$newsheet });
		#	# 以下、不要なシートを削除する。
		#	my @sheets = $self->sheetsname();	# 全シート名を取得。
		#}

		#my @allSheets = $newbook->sheetsname();
		#my $activesheet = $newbook->sheetname();
		#foreach my $value ( @allSheets ) {
		#	unless( "$activesheet" eq "$value") {
		#		# 不要なシートを削除する。
		#		$newbook->sheetdelete($value);
		#	}
		#}

		#say "移動後のブック名：" . $self->{excel}->ActiveWorkbook->{Name};
		$self->{childexcel} = $self->{excel}->ActiveWorkbook;
#say  "オブジェクト->($self->{activeWindow})" . "移動後のブック名：" . $self->{activeWindow}->{Name};
#say  "移動後のブック名：" . $self->{activeWindow}->{Name};
		$self->{activePage} = $self->{childexcel}->[($#{$self->{childexcel}})];

		#return $newbook;
		#return "";
		return $activeBook;
	}

	# 以降は、引数が存在する前提の処理。
	my $argIndex;
	my $argValue;
	my $reg = qr/(?<fm>first)|(?<bm>before|前|左)|(?<am>after|後|右)|(?<lm>last)/i;	# 移動先の指定確認。
	#my $reg = qr/(first)|(before|前|左)|(after|後|右)|(last)/;	# 移動先の指定確認。
	while( ($argIndex, $argValue) = each @arg ) {
		if( $argValue =~ $reg ) {
			# 引数に移動指定が含まれていることになる。
			#$reg = $+{bm} . $+{am} . $+{fm} . $+{lm};
			$reg = "$+{bm}$+{am}$+{fm}$+{lm}";
#say "(${^MATCH})($reg)フラググググググググググググググググ：$argValue";
			last;
#return;
#		}
#			#if( "$argValue" eq "$+{bm}" ) {
#			if( $argValue eq $+{bm} ) {
#				$argValue = "Before";
##				last;
#			}
#			elsif( "$argValue" eq "$+{am}" ) {
#				$argValue = "After";
##				last;
#			}
#			elsif( "$argValue" eq "$+{fm}" ) {
#				# 先頭に移動。
#				$argValue = "Before";
##				last;
#			}
#			elsif( "$argValue" eq "$+{lm}" ) {
#				# 後尾に移動。
#				$argValue = "After";
##				last;
#			}
#			last;
		}
	}
		if( "$argValue" eq "$reg" ) {
			$argValue = "Before";
		}
		elsif( "$argValue" eq "$reg" ) {
			$argValue = "After";
		}
		elsif( "$argValue" eq "$reg" ) {
			# 先頭に移動。
			$argValue = "Before";
		}
		elsif( "$argValue" eq "$reg" ) {
			# 後尾に移動。
			$argValue = "After";
		}
		elsif( $arg3 ) {
			carp "第3引数指定不正($arg3)($reg)";
			return ""
		}

	my $flag = $arg2;	# こんな代入方法はバグの元。	todo: 削除。
	my $movesheet;
	my $newsheet;
	#my @sheets = $self->sheetsname();	# 全シート名を取得。
	#my @sheets;
	#if( "\L$arg3" =~ /(?<fm>first)|(?<bm>before|前|左)|(?<am>after|後|右)|(?<lm>last)/ ) {
	#if( $arg3 ) {
	#	# 第1引数のシートを第3引数で指定する第2引数のシート前後に移動する。	todo: 日本語がおかしい。書き直し。
	#	#	そう思ったが、第3引数がある場合、特別措置として処理する。
	#	#		if( "\L$arg3" eq "$+{bm}" ) {
	#	#			$flag = "Before";
	#	#		}
	#	#		elsif( "\L$arg3" eq "$+{am}" ) {
	#	#			$flag = "After";
	#	#		}
	#	#		elsif( "\L$arg3" eq "$+{fm}" ) {
	#	#			# 先頭に移動。
	#	##			if( ref $arg2 eq 'HASH' ) {
	#	##				# 移動先が別ブックの場合、かつ先頭指定の場合の取得。
	#	##				my $newsheetParent = $arg2->Parent();
	#	##				#@sheets = $newsheetParent->sheetsname();
	#	##				$newsheet = $newsheetParent->Worksheets(1);
	#	##			}
	#	##			else{
	#	##				#my @sheets = $self->sheetsname();	# 全シート名を取得。
	#	##				$newsheet = $book->Worksheets(1);
	#	##			}
	#	#			$flag = "Before";
	#	#		}
	#	#		elsif( "\L$arg3" eq "$+{lm}" ) {
	#	#			# 後尾に移動。
	#	#			#$newsheet = $book->Worksheets(scalar @sheets);
	#	##			if( ref $arg2 eq 'HASH' ) {
	#	##				# 移動先が別ブックの場合、かつ末尾指定の場合の取得。
	#	##				my $newsheetParent = $arg2->Parent();
	#	##				my @sheets = $newsheetParent->sheetsname();
	#	##				$newsheet = $newsheetParent->Worksheets(scalar @sheets);
	#	##			}
	#	##			else{
	#	##				my @sheets = $self->sheetsname();	# 全シート名を取得。
	#	##				$newsheet = $book->Worksheets(scalar @sheets);
	#	##			}
	#	#			$flag = "After";
	#	#		}
	#}
	##elsif( $arg2 ) {
	##	# 第3引数がなく、第2引数がある場合の処理。
	##	my $refarg2 = ref $arg2;
	##	my $refarg1 = ref $arg1;
	##	if( $refarg2 eq 'ARRAY' ) {
	##		# 複数のシートを選択していることが予想される。
	##	}
	##	elsif( ref $refarg2 eq 'HASH' ) {
	##		# 別ブックのシートを選択していることが予想される(自ブックの可能性も捨てきれない)。
	##	}
	##	else{
	##		# どれにも当てはまらなければ自ブックのシートだと判断する。
	##		#if( $arg2 =~ /\d+/ ) {
	##		#	# 数字のみの場合はシート番号だと判断する。
	##		#}
	##		$refarg2 = $arg2;
	##	}
	##	return $self->sheetmove()
	##}
	##elsif( $arg1 ) {
	##	# 第2引数までがなく、第1引数がある場合の処理。
	##}
	#elsif( $argValue ) {
	#}
	if( $argIndex == 2 and $argValue ) {
		my @tmpsheets;
		my @sheets;
		# 第3引数に移動指定が存在する。
		if( ref $arg1 eq 'ARRAY' ) {
			# 配列の場合、中身を確認する。
			@sheets = $self->sheetsname();	# 全シート取得。
			while( my($index, $value) = each @sheets ) {
				if( $arg1->[$index] eq $value ) {
					push @tmpsheets, $value;
				}
			}
			$movesheet = \@tmpsheets;
			#if( scalar @tmpsheets <= 0 and $sortarg1[-1] <= scalar @sheets and scalar @tmpsheets <= scalar @sheets and $sortarg1[-1] =~ /\d+/ ) { #and scalar @tmpsheets == scalar @$arg1 ) {
			if( scalar @tmpsheets <= 0 ) {
				# 配列内容をシート番号扱い。
				my @sortarg1 = sort {$a <=> $b} @$arg1;
				if( $sortarg1[-1] <= scalar @sheets and scalar @tmpsheets <= scalar @sheets and $sortarg1[-1] =~ /\d+/ ) { #and scalar @tmpsheets == scalar @$arg1 ) {
					#	その条件1：移動対象シートが存在しないこと。
					#	その条件2：配列最後の数字が全シート数より等しいか小さいこと。
					#	その条件3：移動対象シートが全シートより等しいか小さいこと。
					#	その条件4：配列最後の数字が数字であること。
					$movesheet = $arg1;
				}
			}
			if( scalar @tmpsheets == scalar @sheets ) {
				# 配列内容が全シートの場合、新規ブックに移動する(正確にはコピー後ブックを閉じる)。
#say "移動関数でコピー実施($movesheet)($newsheet)($argValue)。";
#				$sheetcopy->($self, $movesheet, $newsheet, $argValue);
#my $book = $self->bookname();
#say "コピー後に開いているブック名：$book";
#				return
			}
			else{
				# そうでなければ、複数シートを新規Excelブックに移動する。
				undef $newsheet;
				undef $flag;
			}
		}
		elsif( $arg1 =~ /HASH/ ) {
			# 通常のシート指定だと判断する。
#say "通常のハッシュなので、シート名を表示できる($arg1->{Name})。";
			$movesheet = $arg1;
		}
		elsif( $arg1 ) {
			# 直接のシート名指定だと判断する。
			$movesheet = $self->sheetObject($arg1);
			if( $movesheet ) {
#say "ハッシュだよね($arg1)？" . ref $arg1 ;#. "違う--->" . $arg1->{Name};
				carp "存在しないシート名(第1引数：$arg1)(" . $self->bookname() . ")。";
				return ""
			}
		}
		if( ref $arg2 eq 'ARRAY' ) {
			# 配列の場合、異常と判断する。
			carp "第2引数は複数シートを受け付けない(奇天烈な終了)。";
			return ""
		}
		elsif( $arg2 =~ /HASH/ ) {
			# 通常のシート指定だと判断する。
			$newsheet = $arg2;
		}
		elsif( $arg2 ) {
			# 直接のシート名指定だと判断する。
#say "sheetmove関数：$arg2";
			$newsheet = $self->sheetObject($arg2);
#say "($movesheet)($argValue---$flag)aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa$arg1($newsheet)($movesheet->{Name})$arg2";
			unless( $newsheet ) {
				carp "存在しないシート名(第2引数：$arg2)(" . $self->bookname() . ")。";
				return ""
			}
		}
		$flag = $argValue;
#say "実際の移動(移動シート名：$movesheet)(基準シート名：$newsheet)(フラグ：$flag)";
		if( scalar @tmpsheets == scalar @sheets ) {
			# 配列内容が全シートの場合、新規ブックに移動する(正確にはコピー後ブックを閉じる)。
			$sheetcopy->($self, $movesheet, $newsheet, $flag);
			$self->close;
			my $parentbook = $newsheet->Parent();
#say "コピー後のコピー先ブック名：$parentbook->{Name}";
			$parentbook = $self->exchangeBook($parentbook->{Name});	# アクティブブック変更。
			return $parentbook
		}
		else{
			$sheetmove->($self, $movesheet, $newsheet, $flag)
		}
	}
	elsif( $argValue ) {
		# ここは、移動指定が存在する前提の処理になる(第3引数への移動指定を除く)。
		#	※引数値が文字列だからこそ判定できた。
		my @sheets = $self->sheetsname();	# 全シート取得。
		foreach my $sheetname ( @sheets ) {
			if( $argValue eq $sheetname ) {
				undef $argIndex;	# シート名とかぶる。
				last;
			}
		}
		if( $argIndex == 0 ) {
			# 第1引数に移動指定が存在する。
			$movesheet = $self->sheetObject();	# アクティブシートを移動させる。
			if( "\L$argValue" eq "$+{bm}" ) {
				# 前指定の場合の移動先シート取得。
				$newsheet = $book->ActiveSheet->{Previous};
			}
			elsif( "\L$argValue" eq "$+{am}" ) {
				# 後指定の場合の移動先シート取得。
				$newsheet = $book->ActiveSheet->{Next};
			}
			$flag = $argValue;
		}
		elsif( $argIndex == 1 ) {
			# 第2引数に移動指定が存在する。
			if( ref $arg1 eq 'ARRAY') {
				# 配列の場合、配列を動かす。
				$movesheet = $arg1;
				$newsheet = $self->sheetObject();	# アクティブシートに移動させる。
			}
			else{
				$movesheet = $self->sheetObject();	# アクティブシートを移動させる。
				$newsheet = $arg1;
#say "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa$arg1($newsheet)($movesheet->{Name})$arg2";
			}
			$flag = $argValue;
		}
		else{
			# 移動指定取り消し。
			if( $arg1 ) {
				# 第1引数のみ存在する(シート名として)。
				$movesheet = $self->sheetObject();	# アクティブシートを移動させる。
				$newsheet = $arg1;
			}
			elsif( $arg2 ) {
				# 第2引数がシート名。
				$movesheet = $arg1;
				$newsheet = $arg2;
			}
			else{
				carp "存在しないシート移動指定(奇天烈な終了)。";
				return ""
			}
			$flag = 'After';
		}
		$self->sheetmove($movesheet, $newsheet, $flag)
	}
	else{
		# ここは、移動指定が存在しない前提の処理になる。
		#	※引数値が文字列ではない可能性があるため。
		if( $argIndex == 0 ) {
			# 第1引数に何かしらの引数が存在する。
			if( ref $arg1 eq 'ARRAY') {
				# todo: ここの処理は重複するため、削除などの書き換えが必要。
#				my @tmpsheets;
#				my @sheets = $self->sheetsname();	# 全シート取得。
#				while( my($index, $value) = each @sheets ) {
#					if( $arg1->[$index] eq $value ) {
#						push @tmpsheets, $value;
#					}
#				}
#				if( scalar @tmpsheets == scalar @sheets ) {
#					# 配列内容が全シートの場合、新規ブックに移動する(正確にはコピー後ブックを閉じる)。
#				}
#				else{
#					# そうでなければ、複数シートを新規Excelブックに移動する。
#					$movesheet = \@tmpsheets;
#					undef $newsheet;
#					undef $flag;
#				}
				$movesheet = $arg1;
				#$newsheet = $self->sheetObject();	# アクティブシートを移動させる。
				#$flag = 'After';
				undef $newsheet;
				undef $flag;
			}
			else{
				$movesheet = $self->sheetObject();	# アクティブシートを移動させる。
				$newsheet = $arg1;
				$flag = 'After';
			}
		}
		elsif( $argIndex == 1 ) {
			# 第2引数に何かしらの引数が存在する。
			$movesheet = $arg1;
			$newsheet = $arg2;
			$flag = 'After';
		}
		$self->sheetmove($movesheet, $newsheet, $flag)
	}
#$sheetmove->($self, $self->{activePage}, 'SheetE', '前');
#return;
	#if( $arg1 and $arg2 ) {
	#	# 第1引数のシートを第2引数のシート前後に移動する。
	#	my $ref1 = ref $arg1;
	#	my $newsheet = $arg2;
	#	#if( $ref1 eq 'ARRAY' ){
	#	#	# 複数のシートを移動することを想定している。
	#	#	$movesheet = $self->
	#	#	$newsheet = $arg1;	# 複数のシートを移動するための代入(これが移動する)。
	#	#}
	#	##elsif( $ref1 eq 'HASH' ){
	#	##	# 別ブックのシート移動を想定している。
	#	##}
	#	#else{
	#	#	# 当ブックのシート名を想定している。
	#	#	$movesheet = $arg1;
	#	#}
	#	$movesheet = $arg1;
	#	if( !(defined $arg3) and $ref1 ne 'HASH' and "\L$arg2" =~ /(?<fm>first)|(?<bm>before|前|左)|(?<am>after|後|右)|(?<lm>last)/ ) {
	#		# 第3引数が空の場合に調べる。
	#		if( "\L$arg2" eq "$+{bm}" ) {
	#			# 前に移動。
	#			unless( $ref1 eq 'ARRAY' ) {
#say #"arg2はあるが、arg3($arg3)はない前提の処理。";
	#				$movesheet = $self->sheetObject();	# アクティブシートを移動させる。
	#			}
	#			$newsheet = $self->sheetObject($arg1);	# 起動目標のシート名
	#			$flag = "Before";
	#		}
	#		elsif( "\L$arg2" eq "$+{am}" ) {
	#			# 後ろに移動。
	#			unless( $ref1 eq 'ARRAY' ) {
	#				$movesheet = $self->sheetObject();	# アクティブシートを移動させる。
	#			}
	#			$newsheet = $arg1;	# 起動目標のシート名
	#			$flag = "After";
	#		}
	#		elsif( "\L$arg2" eq "$+{fm}" ) {
	#			# 先頭に移動。
	#			unless( $ref1 eq 'ARRAY' ) {
	#				$movesheet = $self->sheetObject($arg1);	# 第1引数の指定シートを移動させる。
	#			}
	#			if( ref $arg1 eq 'HASH' ) {
	#				# 移動先が別ブックの場合、かつ先頭指定の場合の取得。
	#				my $newsheetParent = $arg1->Parent();
	#				#@sheets = $newsheetParent->sheetsname();
	#				$newsheet = $newsheetParent->Worksheets(1);
	#			}
	#			else{
	#				#my @sheets = $self->sheetsname();	# 全シート名を取得。
	#				$newsheet = $book->Worksheets(1);
	#			}
	#			$flag = "Before";
	#		}
	#		elsif( "\L$arg2" eq "$+{lm}" ) {
	#			# 後尾に移動。
	#			#$newsheet = $book->Worksheets(scalar @sheets);
	#			unless( $ref1 eq 'ARRAY' ) {
	#				$movesheet = $self->sheetObject($arg1);	# 第1引数の指定シートを移動させる。
	#			}
	#			if( ref $arg1 eq 'HASH' ) {
	#				# 移動先が別ブックの場合、かつ末尾指定の場合の取得。
	#				my $newsheetParent = $arg1->Parent();
	#				my @sheets = $newsheetParent->sheetsname();
	#				$newsheet = $newsheetParent->Worksheets(scalar @sheets);
	#			}
	#			else{
	#				my @sheets = $self->sheetsname();	# 全シート名を取得。
	#				$newsheet = $book->Worksheets(scalar @sheets);
	#			}
	#			$flag = "After";
	#		}
	#	}
	#	elsif( $arg1 ) {
	#		# 第1引数がある場合、
	#	}

	#	unless( $flag ) {
	#		# 移動先指定(第3引数)がない場合、右に置く。
	#		$flag = 'after';
	#	}
	#	$sheetmove->($self, $movesheet, $newsheet, $flag);
	#}
	##my $movesheetref = ref $arg1;	# リファレンスかどうか。
	##my $movesheetref = ref $arg2;	# リファレンスかどうか。
	##if( $arg1 =~ /(?:\d+)/ and "\L$arg2" =~ /(?<fm>first)|(?<bm>before|前|左)|(?<am>after|後|右)|(?<lm>last)/ ) {
	##	my $flag;
	##	my @sheets = $self->sheetsname();	# 全シート名を取得。
	##	my $movesheet = $book->Worksheets($sheets[($arg1-1)]);
	##	unless( $movesheet ) {
	##		carp "存在しないシート番号を指定している($arg1)。";
	##		return
	##	}

	##	if( "\L$arg2" eq "$+{bm}" ) {
	##		$flag = "Before";
	##	}
	##	elsif( "\L$arg2" eq "$+{am}" ) {
	##		$flag = "After";
	##	}
	##	elsif( "\L$arg2" eq "$+{fm}" ) {
	##		# 先頭に移動。
	##		$movesheet = $book->Worksheets(1);
	##		$flag = "Before";
	##	}
	##	elsif( "\L$arg2" eq "$+{lm}" ) {
	##		# 後尾に移動。
	##		$movesheet = $book->Worksheets(scalar @sheets);
	##		$flag = "After";
	##	}
	##	$sheetmove->($self, $book->ActiveSheet, $movesheet, $flag );
	##	return $movesheet
	##}
	##elsif( "\L$arg1" =~ /(?<fm>first)|(?<bm>before|前|左)|(?<am>after|後|右)|(?<lm>last)/ and ref $arg2 eq 'Win32::OLE' and ref $arg3 eq 'Win32::OLE' ) {
	##	# 第1引数が移動先指定。
	##	# 第2引数は移動元のExcelブックシートオブジェクト。
	##	# 第3引数に、移動先のExcelブックシートオブジェクト。
	##	my $homeBook = $book->ActiveSheet->{Next};
	##	unless( $homeBook ) {
	##		$homeBook = $book->ActiveSheet->{Previous};
	##	}
	##	unless( $homeBook ) {
	##		carp "シート移動の条件が未達成。";
	##		return ""
	##	}
	##	my $flag;
	##	if( "\L$arg1" eq "$+{bm}" ) {
	##		$flag = "Before";
	##	}
	##	elsif( "\L$arg1" eq "$+{am}" ) {
	##		$flag = "After";
	##	}
	##	else{
	##		carp "現在未対応場所を指定している($arg2)。";
	##		return
	##	}
	##	$sheetmove->($self, $arg2, $arg3, $flag );
	##	$homeBook->excelSheetActive();#	←☆やばいぞ。

	##	return
	##}
	###elsif( "\L$arg1" =~ /(?<fm>first)|(?<bm>before|前|左)|(?<am>after|後|右)|(?<lm>last)/ and ref $arg2 eq 'Win32::OLE' ) {
	###	carp "この形式では現在対応できない(私の技術力不足)。";
	###	return "";
	###	# 第1引数が移動先指定。
	###	# 第2引数に、移動先のExcelブックシートオブジェクト。
	###	my $activeSheet = $book->ActiveSheet->{Name};
	###	my $moveSheet = $book->ActiveSheet;
	###	my @allSheet = $self->excelSheetsname;
	###	my $homeBook = $book->ActiveSheet->{Next};
	###	unless( $homeBook ) {
	###		$homeBook = $book->ActiveSheet->{Previous};
	###	}
	###	unless( $homeBook ) {
	###		carp "シート移動の条件が未達成。";
	###		return ""
	###	}
	###	my $flag;
	###	if( "\L$arg1" eq "$+{bm}" ) {
	###		$flag = "Before";
	###	}
	###	elsif( "\L$arg1" eq "$+{am}" ) {
	###		$flag = "After";
	###	}
	###	else{
	###		carp "現在未対応場所を指定している($arg2)。";
	###		return
	###	}
	###	$excelSheetMove->($self, $moveSheet, $arg2, $flag );
	###	$homeBook->excelSheetActive();#	←☆やばいぞ。

	###	return
	###}
	##elsif( $arg2 and "\L$arg1" =~ /(?<fm>first)|(?<bm>before|前|左)|(?<am>after|後|右)|(?<lm>last)/ ) {
	##	# 第2引数をシート名だと判断し、第1引数を移動場所と判断する。
	##	my @sheets = $self->sheetsname();	# 全シート名を取得。
	##	my $movesheet;
	##	while( my( $index, $value ) = each @sheets ) {
	##		if( "$value" eq "$arg2" ) {
	##			$movesheet = $self->sheetmove($index+1, $arg1);
	##			last;
	##		}
	##	}
	##	return $movesheet
	##}
	##elsif( ref $arg1 eq 'ARRAY' and $arg2 and "\L$arg3" =~ /(?<fm>first)|(?<bm>before|前|左)|(?<am>after|後|右)|(?<lm>last)/ ) {
	##	# 第1引数が配列リファレンスの場合、複数シートを選択後に移動する(第1引数・第2引数ともにシート名)。
	##	# ※配列のなかに存在しないシート名が含まれる場合は、無視する。
	##	my @sheets = $self->sheetsname();	# 全シート名を取得。
	##	my @movingSource;	# 移動させるシート名
	##	my $destination;	# 移動先基準のシート名
	##	my @argSheetsname;
	##	while( my($index, $value) = each @$arg1 ) {
	##		if( "@sheets" =~ /$value/ ) {
	##			# 正規表現を毎回実行させているため、むちゃくちゃ処理が遅くなっていることだろう。
	##			push @movingSource, $value;
	##		}
	##	}
	##	while( my( $index, $value ) = each @sheets ) {
	##		if( "$value" eq "$arg2" ) {
	##			$destination = $arg2;	# シートが存在する。
	##			last;
	##		}
	##	}
	##	if( defined $movingSource[0] and defined $destination ) {
	##		# 値が存在する。
	##	}
	##	else{
	##		carp "存在しないシート名を指定している(第1引数：@$arg1)(第2引数：$arg2)。";
	##		return
	##	}
	##	$destination = $book->Worksheets($arg2);
	##	$book->Worksheets(\@movingSource)->Select;
	##	my $flag;
	##	if( "\L$arg3" eq "$+{bm}" ) {
	##		$flag = "Before";
	##	}
	##	elsif( "\L$arg3" eq "$+{am}" ) {
	##		$flag = "After";
	##	}
	##	elsif( "\L$arg3" eq "$+{fm}" ) {
	##		# 先頭に移動。
	##		$destination = $book->Worksheets(1);
	##		$flag = "Before";
	##	}
	##	elsif( "\L$arg3" eq "$+{lm}" ) {
	##		# 後尾に移動。
	##		$destination = $book->Worksheets(scalar @sheets);
	##		$flag = "After";
	##	}
	##	$book->Worksheets(\@movingSource)->Move({ $flag=>$destination });

	##	# 移動先のシートオブジェクトを返す(使い道はない)。
	##	#	また、複数シートへの書き込みはできないため、何を考えようが使い道はない。
	##	return $destination
	##}
	##elsif( ref $arg1 eq 'ARRAY' and ! defined $arg2 and ! defined $arg3 ) {
	##	# 第1引数にのみ引数がある場合に限り、複数のシートを移動する。
	##	my @sheets = $self->sheetsname();	# 全シート名を取得。
	##	my @movingSource;	# 移動させるシート名
	##	my $destination;	# 移動先基準のシート名
	##	my @argSheetsname;
	##	while( my($index, $value) = each @$arg1 ) {
	##		if( "@sheets" =~ /$value/ ) {
	##			# 正規表現を毎回実行させているため、むちゃくちゃ処理が遅くなっていることだろう。
	##			push @movingSource, $value;
	##		}
	##	}
	##	if( defined $movingSource[0] ) {
	##		# 値が存在する。
	##	}
	##	else{
	##		carp "存在しないシート名を指定している(第1引数：@$arg1)。";
	##		return
	##	}
	##	$book->Worksheets(\@movingSource)->Select;
	##	$book->Worksheets(\@movingSource)->Move();

	##	# 移動先のExcelオブジェクトを返す(これを受け取らない場合、移動先のExcelを操作できない)。
	##	return $destination
	##}
	##elsif( $arg1 and $arg2 and "\L$arg3" =~ /(?<fm>first)|(?<bm>before|前|左)|(?<am>after|後|右)|(?<lm>last)/ ) {
	##	# 第1引数を基準となるシート名だと判断し、第2引数を移動先基準のシート名と判断する。
	##	my @sheets = $self->sheetsname();	# 全シート名を取得。
	##	my $movesheet;
	##	my $movingSource;	# 移動させるシート名
	##	my $destination;	# 移動先基準のシート名
	##	while( my( $index, $value ) = each @sheets ) {
	##		if( "$value" eq "$arg1" ) {
	##			$movingSource = $value;	# シートが存在する。
	##			last;
	##		}
	##	}
	##	keys @sheets;	# eachでのイテレータリセット。
	##	while( my( $index, $value ) = each @sheets ) {
	##		if( "$value" eq "$arg2" ) {
	##			$destination = $index+1;	# シートが存在する。
	##			last;
	##		}
	##	}
	##	if( defined $movingSource and defined $destination ) {
	##		my $flag;
	##		my $movesheet = $book->Worksheets($destination);
	##		if( "\L$arg3" eq "$+{bm}" ) {
	##			$flag = "Before";
	##		}
	##		elsif( "\L$arg3" eq "$+{am}" ) {
	##			$flag = "After";
	##		}
	##		elsif( "\L$arg3" eq "$+{fm}" ) {
	##			# 先頭に移動。
	##			$movesheet = $book->Worksheets(1);
	##			$flag = "Before";
	##		}
	##		elsif( "\L$arg3" eq "$+{lm}" ) {
	##			# 後尾に移動。
	##			$movesheet = $book->Worksheets(scalar @sheets);
	##			$flag = "After";
	##		}
	##		$sheetmove->($self, $book->Worksheets($movingSource), $movesheet, $flag );
	##	}
	##	else{
	##		carp "存在しないシート名を指定している(第1引数：$arg1)(第2引数：$arg2)。";
	##		return;
	##	}
	##	return $movesheet
	##}

	# 戻り値は、移動後のシートオブジェクトを返す(copyと違う)。
}

sub sheetdelete() {
	# アクティブシートを削除する(引数がある場合はそれを消す)。
	#	また、アクティブシートを消す場合は、戻り値を受け取った方がいいかもしれない(削除後にシートを移動する)。
	my $utf8 = find_encoding('UTF-8');
	my $shiftJIS = find_encoding('Shift-JIS');

	my $self = shift;
	my $activeSheet = shift;	# 第1引数へのシート名指定がある場合、指定のシートを削除する。
	my $book = $self->{activeWindow};
	my $deleteSheet;

	if( $activeSheet ) {
		$deleteSheet = $book->Worksheets($activeSheet);
	}
	else{
		$deleteSheet = $book->ActiveSheet;
	}
	my $homeSheet = $book->ActiveSheet->{Next};
	unless( $homeSheet ) {
		$homeSheet = $book->ActiveSheet->{Previous};
	}
	unless( $homeSheet ) {
		# Excelブックに1つのシートのみ存在し、それを削除しようとした場合、エラーになる。
		carp "シート削除の条件が未達成。";
		return ""
	}

	if( $deleteSheet ) {
		$self->{excel}->{DisplayAlerts} = 0;	# 上書き保存の問い合わせをせずに上書く。
		$sheetdelete->($self, $deleteSheet);	# 削除。
		$self->{excel}->{DisplayAlerts} = 1;
		my $ret = $self->exchangeSheet($homeSheet->{Name});
		return $ret;
	}
	else{
		carp "指定($activeSheet)シートが存在しない。";
	}
}

sub sheetadd() {
	# シートを追加する。
	#	※アクティブシートの右側に追加していく。
	my $utf8 = find_encoding('UTF-8');
	my $shiftJIS = find_encoding('Shift-JIS');

	my $self = shift;
	my $count = shift // 1;
	#my $book = $self->{childexcel};
	my $book = $self->{activeWindow};

	my $newSheet;
	for( my $ii = 0; $count > $ii; $ii++ ) {
		my $moveSheet = $book->ActiveSheet();
		$newSheet = $book->Worksheets->Add();
		$sheetmove->($self, $newSheet, $moveSheet, 'After');	# 移動は必須(ない場合、通常のExcel操作と異なる挙動になる)。
		#$sheetmove->($self, $moveSheet, $newSheet, 'After');	# 移動は必須(ない場合、通常のExcel操作と異なる挙動になる)。
	}

	return $newSheet;
}

sub cells() {
	my $utf8 = find_encoding('UTF-8');
	my $shiftJIS = find_encoding('Shift-JIS');

	my $self = shift;
	my $row = shift;	# 行
	my $column = shift;	# 列
	my $cellWriteValue = shift;	# セルへの書き込む値。
	my $sheet = shift;	# 対象シート名。
	my $activeSheetname;
	my $writeOrCreate = shift;	# 指定シートがない場合、基本はエラーになる。
	my $excel = $self->{excel};
	my $book = $self->{activeWindow};
	#my @workSheet = $self->booksname();
	my @workSheet;

	if( $sheet ) {
		# シート用の引数が設定された場合、探し出す。
		#@workSheet = in $book->Worksheets();
		@workSheet = $self->sheetsname();
		foreach my $value ( @workSheet ) {
		#foreach $activeSheetname ( @workSheet ) {
			#$activeSheetname = $value->Name;
			$activeSheetname = $value;
			if( "$activeSheetname" eq "$sheet"){
#say "指定シートがあるか？($activeSheetname)";
				last;	# break文。
			}
			else{
				undef $activeSheetname;
			}
		}
	}

	if( defined $column == undef ){
		# 第2引数には列指定が入るが、それがない場合、シート名を指定されたと判断する。
		if( $row ) {
			# 第1引数のみの場合、行ではなく、シート名として扱う。
			#@workSheet = in $book->Worksheets();
			@workSheet = $self->booksname();
			foreach my $value ( @workSheet ) {
				$activeSheetname = $value->Name;
				if( "$activeSheetname" eq "$row"){
					last;	# break文。
				}
				else{
					undef $activeSheetname;
				}
			}
		}
		if( $activeSheetname ){
			# 指定シートをcellオブジェクトとして返す。
			return $book->Worksheets("$activeSheetname");
		}
		else{
			carp "指定シートが存在しないもしくはアクティブシートを対象にする($row)。";
			return $book->ActiveSheet();
		}
	}
	elsif( defined $cellWriteValue == undef ){
		# 書き込む値が指定されていない場合、対象セルの値を取得する。
		#	シートを指定できないため、無駄な処理だろう。
		return $book->ActiveSheet->Cells($row, $column)->{Value};
	}
	elsif( defined $sheet == undef ){
		# アクティブシートの指定セルに値を書き込む。
		$book->ActiveSheet->Cells($row, $column)->{Value} = "$cellWriteValue";

		return $book->ActiveSheet->Cells($row, $column);
	}
	elsif( $activeSheetname ){
		# 指定シートの指定セルに値を書き込む。
		#$book->Worksheets("$activeSheetname")->Cells($row, $column)->{Value} = "$cellWriteValue";
		$book->Sheets("$activeSheetname")->Cells($row, $column)->{Value} = "$cellWriteValue";

		return $book->Worksheets("$activeSheetname")->Cells($row, $column);
	}
	else{
		if( defined($writeOrCreate) == undef ) {
			# 指定シートがない場合、エラーにする(引数に何も渡されていない)。
			carp "指定シートが存在しない($sheet)。";
			return
		}
		elsif( $writeOrCreate == 0 ) {
			# 引数に0を渡された場合は、アクティブシートを対象にする(指定シートがない場合に限るが)。
			$book->ActiveSheet->Cells($row, $column)->{Value} = "$cellWriteValue";

			return $book->ActiveSheet->Cells($row, $column);
		}
		else{
			my $tmpSheetname = $book->ActiveSheet->{Name};	# 現在のアクティブシート名を保存。
			$book->Worksheets->Add();	# シートの新規作成。

			$book->ActiveSheet->Cells($row, $column)->{Value} = "$cellWriteValue";	# セルに値を書き込む。
			$book->ActiveSheet->{Name} = "$sheet";	# シート名の変更。
			$book->Worksheets("$tmpSheetname")->Activate;	# 既存のアクティブシートに戻る。

			return $book->ActiveSheet->Cells($row, $column);
		}
	}
}

sub info() {
	# Excelのバージョン情報を返す。
	#	配列への代入。
	#		Excelバージョン
	#		Excelのビルド番号
	#		ExcelのOS情報を取得。
	#		Excelバージョンを文字列化。
	#		この関数の実行年月日。
	my %dayweek = (
			0=>'日',	# Sunday
			1=>'月',	# Monday
			2=>'火',	# Tuesday
			3=>'水',	# Wednesday
			4=>'木',	# Thursday
			5=>'金',	# Friday
			6=>'土',	# Saturday
		);

	my $utf8 = find_encoding('UTF-8');
	my $shiftJIS = find_encoding('Shift-JIS');

	my $self = shift;
	my $refbook = shift;	# 引数を渡された場合、そのブック情報を取得する。
	my $sheet = shift;
	my $excel = $self->{excel};
	my $book = $self->{activeWindow};
	my $bookInfo = $book->{Name};
	my @today = $localtoday->();	# 実行時間を取得
	my $wwday = $dayweek{$today[6]};	# 日曜日から0始まりになる。

	my @info;
	my $version = "$today[0]/$today[1]/$today[2]($wwday) $today[3]:$today[4]:$today[5]";
	say "infoooooooooooooooooooooooooooooooooooooooooooooooooooooooooooooo" . ref $refbook;
	if( ref $refbook eq "Win32::OLE" ) {
		# Excelファイルに関する情報を取得する(引数がExcel-Bookオブジェクトの場合)。
		unless( $excel->{Name} eq $refbook->Parent()->{Name} ) {
			# Excel本体の名前と渡された引数の親オブジェクトの名前が違う場合に親オブジェクトに変換する。
			$refbook = $refbook->Parent();
		}
#say $refbook->{Name} . "よくわからない引数を処理する($refbook)。" . "ブック名：" . ref $refbook;
		my $item = [
			'Title',	#	タイトル
			'Subject',	#	件名
			'Keywords',	#	キーワード
			'Format',	#	フォーマット
			'Comments',	#	コメント

			'Author',	#	著者
			'Last author',	#	最後の作者	←☆設定変更不可。
			'Revision number',	#	改訂番号
			'Document version',	#	文書バージョン
			'Application name',	#	アプリケーション名	←☆設定変更不可。
			'Company',	#	会社
			'Manager',	#	マネージャ
			'Creation date',	#	作成日
			'Last save time',	#	最終保存時間	←☆設定変更不可。
			'Last print date',	#	最終印刷日

			'Content type',	#	コンテンツタイプ	←☆設定変更不可。

			'Hyperlink base',	#	ハイパーリンクの基点
			'Language',	#	言語

			'Template',	#	テンプレート
			'Total editing time',	#	合計編集時間
			'Number of pages',	#	ページ数
			'Number of words',	#	言葉の数
			'Number of characters',	#	文字数
			'Security',	#	セキュリティ	←☆設定変更不可。
			'Category',	#	カテゴリー
			'Number of bytes',	#	バイト数	←☆設定変更不可。
			'Number of lines',	#	行数
			'Number of paragraphs',	#	段落数
			'Number of slides',	#	スライド数
			'Number of notes',	#	ノート数
			'Number of hidden Slides',	#	隠しスライドの数
			'Number of multimedia clips',	#	マルチメディアクリップの数
			'Number of characters (with spaces)',	#	文字数（スペースを含む）
			'Content status',	#	コンテンツステータス
			];
		#while( my($index, $value) = each @item ) {
		#	push @info, $book->BuiltinDocumentProperties->{$item[$ii]}->{Value};
		#}
		foreach my $value ( @$item ) {
			#push @info, $book->BuiltinDocumentProperties->$value->{Value};
			push @info, $refbook->BuiltinDocumentProperties->$value->{Value};
		}
		#my $values = values %$bookInfo;
		#say $bookInfo->{memo};
		#say $bookInfo;
		#say "${bookInfo}aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa$key--->" . $book->{Name};
		#say "${bookInfo}aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa$values--->" . $book->{Name};
		#while( my($key, $value) = each %$bookInfo ) {
		#	say "key($key)->value($value)";
		#}
		push @info, "$today[0]/$today[1]/$today[2]($wwday) $today[3]:$today[4]:$today[5]";
	}
	elsif( $refbook ) {
#say "通常の引数(文字列)($refbook)" . ref $refbook;
		# Excelファイルに関する情報を取得する(引数がExcel-Bookオブジェクトの場合)。
		my @books = $self->booksname();
		my $item = [
			'Title',	#	タイトル
			'Subject',	#	件名
			'Keywords',	#	キーワード
			'Format',	#	フォーマット
			'Comments',	#	コメント

			'Author',	#	著者
			'Last author',	#	最後の作者	←☆設定変更不可。
			'Revision number',	#	改訂番号
			'Document version',	#	文書バージョン
			'Application name',	#	アプリケーション名	←☆設定変更不可。
			'Company',	#	会社
			'Manager',	#	マネージャ
			'Creation date',	#	作成日
			'Last save time',	#	最終保存時間	←☆設定変更不可。
			'Last print date',	#	最終印刷日

			'Content type',	#	コンテンツタイプ	←☆設定変更不可。

			'Hyperlink base',	#	ハイパーリンクの基点
			'Language',	#	言語

			'Template',	#	テンプレート
			'Total editing time',	#	合計編集時間
			'Number of pages',	#	ページ数
			'Number of words',	#	言葉の数
			'Number of characters',	#	文字数
			'Security',	#	セキュリティ	←☆設定変更不可。
			'Category',	#	カテゴリー
			'Number of bytes',	#	バイト数	←☆設定変更不可。
			'Number of lines',	#	行数
			'Number of paragraphs',	#	段落数
			'Number of slides',	#	スライド数
			'Number of notes',	#	ノート数
			'Number of hidden Slides',	#	隠しスライドの数
			'Number of multimedia clips',	#	マルチメディアクリップの数
			'Number of characters (with spaces)',	#	文字数（スペースを含む）
			'Content status',	#	コンテンツステータス
			];	# todo: 重複を削除(移動)。
		# 以下のプログラム美しくない。	todo: 書き換える。
		my $tmpbook = $refbook;
		undef $refbook;
#		if( $tmpbook =~ /\d+/ ) {
#			$refbook = $self->bookObject($tmpbook);
#		}
#		else{
			foreach my $value ( @books ) {
				if( $tmpbook eq $value ) {
#say "目的のブックは見つかったか？" . $value;
					$refbook = $self->bookObject($tmpbook);
					last;
				}
			}
#			if( $refbook ){
#				$refbook = $tmpbook;
#			}
#		}
#		if( $refbook ) {
##			$refbook = $tmpbook;
#		}
#		else{
		unless( $refbook ) {
			carp "存在しないブック名：$tmpbook";
			return ""
		}
		foreach my $value ( @$item ) {
			push @info, $refbook->BuiltinDocumentProperties->$value->{Value};
		}
		push @info, "$today[0]/$today[1]/$today[2]($wwday) $today[3]:$today[4]:$today[5]";
	}
	elsif( $refbook ){
		push @info, $refbook;
		push @info, "2022年5月22日(日) 21:33";	# プログラム作成日。
		push @info, 'asakunotomohiro';
	}
	else{
		# Excel本体に関する情報を取得する(引数無しの場合)。
		push @info, $excel->{Version};
		push @info, $excel->{Build};
		push @info, $excel->{OperatingSystem};	# Excelのアーキテクチャ情報(32bit版もしくは64bit版)であって、OSではない。

		given ( $info[0] ) {
			when ('14.0')	{ $version = 'Excel 2010'; }
			when ('15.0')	{ $version = 'Excel 2013'; }
			when ('16.0')	{ $version = 'Excel 2016 or 2019 or MS365'; }
			when ('16.0')	{ $version = 'Excel 2016'; }	# 私の持っているバージョンがこれ。
			when ('16.0')	{ $version = 'Excel 2019'; }
			when ('16.0')	{ $version = 'Microsoft 365のExcel'; }
			default	{
				carp "意図しないExcelバージョンを利用している($info[0])。";
			};
		};
		push @info, $version;

		push @info, undef;
		push @info, $^O;	# OS名
		push @info, ref $self;
		push @info, ref $book;
		push @info, undef;

		push @info, "$today[0]/$today[1]/$today[2]($wwday) $today[3]:$today[4]:$today[5]";
	}

	return @info if wantarray();
	return $version if defined(wantarray());
}

sub bookObject() {
	# アクティブブックのオブジェクトを返す。
	#	要は、Excel-VBAのように扱える。
	my $utf8 = find_encoding('UTF-8');
	my $shiftJIS = find_encoding('Shift-JIS');

	my $self = shift;
	my $book = shift;
	if( $book =~ /\d+/ ) {
		# 引数のファイル名をブックオブジェクトとして返す。
		undef $book;
		my $excels = $self->{childexcel};
		if( $book <= $excels ) {
			$book = $self->{childexcel}->[$book];
		}
say "数字を引数に渡した結果のブック名：" . $book->{Name};
		#foreach my $tmpbook ( @excels ) {
		#	if( $book eq $tmpbook->{Name} ) {
		#		$book = $tmpbook;
		#		last;
		#	}
		#}
	}
	elsif( $book ) {
		# 引数のファイル名をブックオブジェクトとして返す。
		#undef $book;
		my $excels = $self->{childexcel};
		foreach my $tmpbook ( @$excels ) {
			if( $book eq $tmpbook->{Name} ) {
#say "目的のブックは見つかったか？" . $tmpbook->{Name};
				$book = $tmpbook;
				last;
			}
		}
	}
	else{
		$book = $self->{activeWindow};
	}

	return $book
}

sub sheetObject() {
	# アクティブシートのオブジェクトを返す。
	#	要は、Excel-VBAのように扱える。
	my $utf8 = find_encoding('UTF-8');
	my $shiftJIS = find_encoding('Shift-JIS');

	my $self = shift;
	my $sheet = shift;
	my $book = $self->{activeWindow};
	my $workSheet;
	if( $sheet ) {
		#$workSheet = $self->{activeWindow}->Worksheets($sheet);
		$workSheet = $book->Worksheets($sheet);
#say "sheetObject関数：$sheet  (" . $workSheet->{Name} . ")$sheet->{Name}。" . $book->{Name};
	}
	else{
		$workSheet = $self->{activePage};
	}

	return $workSheet
}

sub main() {
	my $utf8 = find_encoding('UTF-8');
	my $shiftJIS = find_encoding('Shift-JIS');

	my $object = main->new('excel');
	$object->open('abc.xlsx');
	my $abcSheet = $object->sheetObject();
	$object->open('メモYYYYMMDD.xlsx');
	my $ymdSheet = $object->sheetObject();
#$object->new('メモYYYYMMDD.xlsx');
#my @books = $object->booksname();
#say "開いているブック名一覧：@books";
#	my $info = $object->info();
#	say "スカラー：$info";
#	my @info = $object->info('abc.xlsx');
#	#my @info = $object->info('aaaa.xlsx');
#	#my @info = $object->info(0);
#	say "ファイル情報：@info";
#return;
#	my @info = $object->info();
#	say "配列：@info";
#	my @info = $object->info($abcSheet);
#	say "ファイル情報：@info";
#	say '-' x 30;
#	my $book = $object->bookObject();
#	my @info = $object->info($book);
#	say "ファイル情報：@info";
#return;
#$object->sheetcopy( $abcSheet, $ymdSheet, '左');
#	$object->open('すべて移動.xlsx');
#	my @sheets = $object->sheetsname();
#$object->sheetmove( \@sheets, $ymdSheet, '左' );
#my $book = $object->bookname();
#say "コピー後に開いているブック名：$book";
	$object->cells(5, 3, '保存されるか？');	# アクティブシートの指定セルへの書き込み。
	$object->cells(5, 3, '指定シートに書き込む。', '雛形');	# 指定シートの指定セルへの書き込み。
	$object->cells(6, 4, 'アクティブシート', '追加シート', 0);	# 指定シートがない場合、アクティブシートを対象に書き込む。
	$object->cells(6, 4, '指定シートを追加', '追加シート', 1);	# 指定シートがない場合、指定シートを作成後に書き込む。
	say "セルの値->" . $object->cells(1, 1);	# 設定値がない場合、対象セルの値を取得する(シート名の指定はできないため、アクティブシートが対象になる)。
	#my $sheet = $object->cells();	# 引数に何も渡さない場合、アクティブシートオブジェクトが返る。
	#say "cells関数からの戻り値シート名：$sheet->{Name}";
	my @books = $object->booksname();
	say "開いているブック名一覧：@books";
	my @sheets = $object->sheetsname();
	say "アクティブブックのシート一覧：@sheets";
	say "アクティブシート名：" . $object->sheetname();
#	$object->exchangeBook('abc.xlsx');	# アクティブブック変更。
$object->save("セルへの書き込み後のブック");	# アクティブブックを別名保存する。
#say "以上。";
#return;

	my $sheetObject = $object->exchangeSheet('用語集');	# アクティブシート変更。
	#my $sheetObject = $object->exchangeSheet('hoge');
	say "アクティブシート名1：" . $object->sheetname();
	say "アクティブシート名2：" . $sheetObject->{Name};
	my @bookname = $object->bookname();
	say "単発アクティブブック名：" . $object->bookname();
	my $bookname = join('', @bookname);
	say "配列アクティブブック名：$bookname";
	#$object->sheetadd();
	$object->sheetdelete('SheetB');	# 指定シート削除。
	say '-' x 30;
	say "シート移動前のアクティブブック名：" . $object->bookname();
	$object->exchangeSheet('SheetC');
	say "シート移動前のアクティブシート名：" . $object->sheetname();
	#$object->sheetmove(['5W1H', 'SheetC'], 'last');
	#$object->sheetmove(['5W1H', 'SheetC'], 'first');
	#$object->sheetmove('5W1H', 'first');
	#失敗	$object->sheetmove('Sheet7', '前');
	my $sheetObject = $object->sheetObject();
say "main関数のアクティブシート名：" . $sheetObject->{Name};
	$sheetObject = $object->sheetObject('Sheet7');
say "main関数の指定シート名：" . $sheetObject->{Name};
	$object->sheetmove('Sheet7', '前');	# アクティブシートをシート7の前に移動させる・・・つもりなのだが・・・。
	#$object->sheetmove('Sheet7', '後');	# アクティブシートをシート7の後ろに移動させる・・・つもりなのだが・・・。
	#my $booktmp = $object->bookObject();	# アクティブシートを新規Excelブックに移動。
	#失敗	$booktmp->Sheets("初期設定(ターミナル・Bash・キーボード)")->Move({ After=>'Sheet7' });	# 手動で移動してみる。
	#失敗	$booktmp->Worksheets("雛形")->Move({ After=>'SheetA' });	# 手動で移動してみる。
	#$booktmp->ActiveSheet->Move({ After=>'SheetA' });	# 手動で移動してみる。
	#$self->{excel}->	そもそもselfがない。
	#$object->sheetmove('5W1H', 'Sheet7', '前');
	$object->exchangeSheet('初期設定(ターミナル・Bash・キーボード)');
	$object->save("シート移動前のブック");	# アクティブブックを別名保存する。
	#my $movebeforebook = $object->sheetmove();	# アクティブシートを新規Excelブックに移動。
	#say "シート移動後のアクティブブック名：" . $object->bookname();
	#say "シート移動後のアクティブシート名：" . $object->sheetname();
	#say "シート移動前のアクティブブック名：" . $movebeforebook->{Name};
	#say "シート移動前のアクティブシート名：" . $movebeforebook->ActiveSheet->{Name};
	#say '-' x 30;
	#$object->save("ブック移動後のシート");	# アクティブブックを別名保存する。

	#my $sheetObject = $object->exchangeBook('abc.xlsx');	# アクティブブック名変更。

	#say "切り替え後のアクティブブック名：" . $object->bookname();
	#say "切り替え後のアクティブシート名：" . $object->sheetname();
	#$object->sheetmove('SheetA', '前');
	##$object->sheetmove('SheetA', 'last');
	#say "アクティブブック名：$sheetObject->{Name}";
	#say "アクティブシート名：" . $sheetObject->ActiveSheet->{Name};

	#$object->sheetadd(3);
	#say "セーブ前のアクティブブック名：" . $object->bookname();
	#$object->save("hoge");	# アクティブブックを別名保存する。
	#$object->close() or say "アクティブブック終了(" . $object->bookname() . ")。";
	#@books = $object->booksname();
	#say "開いているブック名一覧：@books";
	#say "アクティブブック名：" . $object->bookname();
	#say "アクティブシート名：" . $object->sheetname();
	#my @bookname = $object->bookname();
	#my $bookname = join('', @bookname);
	#say "配列アクティブブック名：$bookname";
	#my @books = $object->booksname();
	#say "開いているブック名一覧：@books";
	#say "-" x 30;

	say "以上。";
}
&main();

# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
