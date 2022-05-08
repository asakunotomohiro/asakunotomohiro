use v5.24;
use Cwd;
use utf8;
use strict;
no warnings 'experimental::smartmatch';	# switch用警告抑止。

binmode STDOUT, ':encoding(UTF-8)';
binmode STDIN,  ':encoding(UTF-8)';
#binmode STDERR, ':encoding(UTF-8)';
#binmode STDERR, ':encoding(Shift-JIS)';	処理が固まる。
#binmode STDERR, ':encoding(cp932)';	処理が固まる。


BEGIN { push @INC, "."; };
our $VERSION = "0.002";


my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "オブジェクト指向プログラミング-OLE版Excel読み書き(親)";

package Excel::main;
use Win32::OLE qw(in with CP_UTF8);
use Win32::OLE::Const 'Microsoft Excel';
use Encode;
use Carp;

#use utf8;
#binmode STDOUT, ':encoding(UTF-8)';
#binmode STDIN,  ':encoding(UTF-8)';
#binmode STDERR, ':encoding(UTF-8)';

sub DESTROY {
	my $utf8 = find_encoding('UTF-8');
	my $shiftJIS = find_encoding('Shift-JIS');
	my $self = shift;
	if( Win32::OLE->LastError() ) {
		my $errMas = $utf8->decode(Win32::OLE->LastError());
		# ファイル名(Path含む)が文字化けしてしまう(困る)。
		#say "<$errMas>"
	}

	#say "close前" . $self->{object};
	#$self->{userSpecOffice}->ActiveWindow->close();
	#$self->{userSpecOffice}->Activate->close();
	#$self->{userSpecOffice}->SaveAs('test');
	#$self->{userSpecOffice}->close();
	my $switchOffice = $self->{office};
	given ( $shiftJIS->encode("\L$switchOffice") ) {	# specification　要は、ユーザが指定したOfficeを修了する。
		when (/excel/)	{ $self->{userSpecOffice}->close(); }
		when (/word/)	{ $self->{userSpecOffice}->ActiveWindow->close(); }
		when (/access/)	{ say "close方法を調べること($switchOffice)。"; }
		when (/powerpoint/)	{ say "close方法を調べること($switchOffice)。"; }
		when (/outlook/)	{ say "close方法を調べること($switchOffice)。"; }
		when (/onenote/)	{ carp "close失敗？($switchOffice)。" }
		when (/publisher/)	{ say "close方法を調べること($switchOffice)。"; }
		when (/visio/)	{ say "close方法を調べること($switchOffice)。"; }
		when (/project/)	{ say "close方法を調べること($switchOffice)。"; }
		default	{ carp "close失敗($switchOffice)。" };
	};
	#say "close後" . $self->{object};
	#say "quit前" . $self;
	$self->Quit();
	#say "quit後" . $self;
	#say "quit後";
}

sub new() {
	my $utf8 = find_encoding('UTF-8');
	my $shiftJIS = find_encoding('Shift-JIS');

	my $self = shift;
	$self = ref($self) || $self;
	#my $switchOffice = shift // 'undef';
	my $switchOffice = shift;
	#carp "第1引数にMicrosoft-Office製品の指定必須($switchOffice)。" if $shiftJIS->encode($switchOffice);
	carp "第1引数にMicrosoft-Office製品の指定必須($switchOffice)。" unless $switchOffice;

	#Win32::OLE->Option(CP=>CP_UTF8, Warn=>3 );	3を指定した場合、エラーの場合中断する？
	Win32::OLE->Option(CP=>CP_UTF8);
	my $data = {};	# 無名ハッシュ
	#given ( $shiftJIS->decode("\U$switchOffice") ) {
	#given ( $shiftJIS->encode("\U$switchOffice") ) {
	#given ( "\U$switchOffice" ) {
	#my $switch = $shiftJIS->encode("$switchOffice");
	#given ( "\L$switch") {
	given ( $shiftJIS->encode("\L$switchOffice") ) {
		when ('excel')	{ $switchOffice = 'Excel.Application' }
		when ('word')	{ $switchOffice = 'Word.Application' }
		when ('access')	{ $switchOffice = 'Access.Application' }
		when ('powerpoint')	{ $switchOffice = 'PowerPoint.Application' }	# あっているのか不明。	https://docs.microsoft.com/ja-jp/office/vba/api/powerpoint.application
		when ('outlook')	{ $switchOffice = 'Outlook.Application' }
		when ('onenote')	{ say "$switchOffice" }	# そんな物ない？
		when ('publisher')	{ $switchOffice = 'Publisher.Application' }	# https://docs.microsoft.com/ja-jp/office/vba/publisher/concepts/using-events-with-the-application-object-publisher
		when ('project')	{ $switchOffice = 'MSProject.Application' }	# そんな物ない？	https://docs.microsoft.com/ja-jp/office/vba/api/overview/project
		when ('visio')	{ $switchOffice = 'Visio.Application' }	# そんな物ない？	https://docs.microsoft.com/ja-jp/office/vba/api/visio.applicationsettings
		default	{ carp "MS-Office製品名を第1引数に指定すること($switchOffice)。" };
	};
	#say "$switchOffice";
	#my $office = Win32::OLE->new($switchOffice, 'Quit') or die "${switchOffice}が存在しない。";
	#my $office = Win32::OLE->new($switchOffice, sub {$_[0]->Quit;}) or die "${switchOffice}が存在しない。";
	my $office = Win32::OLE->new($switchOffice) or die "${switchOffice}が存在しない。";
	#my $office = Win32::OLE->new('Excel.Application') or die "${switchOffice}が存在しない。";

	$data = {
			office => $switchOffice,
			object => $office,
			#object => Win32::OLE->new($switchOffice) or die "${switchOffice}が存在しない。",	←☆失敗。
		};

	#say $data->{object};
	#my $work = $office->Workbooks->Add(1);	# お試し処理。
	bless $data, $self;	# インスタンス生成
}

sub open() {
	my $utf8 = find_encoding('UTF-8');
	my $shiftJIS = find_encoding('Shift-JIS');

	my $self = shift;
	my $filename = shift;

	$self->{filename} = "";	# 渡された引数のみの代入用キー。
	$self->{fullFilename} = "";	# ファイルが存在する場合、フルPath含めての代入用キー。
	$self->{userSpecOffice} = "";	# ユーザが指定したOffceを起動したときのインスタンス生成代入用キー。
	my $switchOffice;	# 各Office製品ごとに振り分けるための一時変数(オブジェクト指向に反しているように思うが・・・)。
	if( $filename ) {
		# 引数がある場合の処理。
		my $dirFilename = File::Spec->rel2abs( $filename );	# Path取得。
		$dirFilename = $shiftJIS->encode($dirFilename);	# SJISになったまま作業を継続するため、正規表現や比較演算子の場合は、戻す必要がある。
		if( -f $dirFilename ) {
			#"ファイル有り(" . $shiftJIS->decode($dirFilename) . ")。";
			$self->{filename} = "$filename";
			$self->{fullFilename} = "$dirFilename";
			#say $dirFilename;
			#$self->{userSpecOffice} = $self->{object}->Workbooks->Open( $dirFilename );
			#say $self->{object}->Workbooks;
			#my $workbook = $self->{object}->Workbooks->Open( $dirFilename );	# specification　要は、ユーザが指定したExcelを起動する。
			my $switchOffice = $self->{office};
			given ( $shiftJIS->encode("\L$switchOffice") ) {	# specification　要は、ユーザが指定したExcelを起動する。
				when (/excel/)	{ $self->{userSpecOffice} = $self->{object}->Workbooks->Open( $dirFilename ); }
				when (/word/)	{ $self->{userSpecOffice} = $self->{object}->Documents->Open( $dirFilename ); }
				when (/access/)	{}
				when (/powerpoint/)	{}
				when (/outlook/)	{}
				when (/onenote/)	{ carp "利用不可？($switchOffice)。" }
				when (/publisher/)	{}
				when (/visio/)	{}
				when (/project/)	{}
				#default	{ carp $shiftJIS->encode($carpMessage) . "($switchOffice)。" };#	固まる。
				#default	{ carp $shiftJIS->decode("$carpMessage") . "($switchOffice)。" };#	Wide character at Excel/main.pm line 139.
				#default	{ carp $utf8->encode($carpMessage) . "($switchOffice)。" };#	固まる。
				#default	{ carp $utf8->decode("$carpMessage") . "($switchOffice)。" };#	Wide character at Excel/main.pm line 146.
				default	{ carp "不正な引数($switchOffice)。" };
			};
		}
	}
	else{
		# 引数がない場合、指定のOfficeを新規起動する。
		#$self->{userSpecOffice} = $self->{object}->Workbooks->Add(1);	# Excelシートを1枚だけ新規作成する。
		my $switchOffice = $self->{office};
		given ( $shiftJIS->encode("\L$switchOffice") ) {	# specification　要は、ユーザが指定したOfficeを新規起動する。
			when (/excel/)	{ $self->{userSpecOffice} = $self->{object}->Workbooks->Add(1); }
			when (/word/)	{ $self->{userSpecOffice} = $self->{object}->Documents->Add(); }
			when (/access/)	{ carp "利用方法を調べること($switchOffice)。" }
			when (/powerpoint/)	{ carp "利用方法を調べること($switchOffice)。" }
			when (/outlook/)	{ carp "利用方法を調べること($switchOffice)。" }
			when (/onenote/)	{ carp "利用不可？($switchOffice)。" }
			when (/publisher/)	{ carp "利用方法を調べること($switchOffice)。" }
			when (/visio/)	{ carp "利用方法を調べること($switchOffice)。" }
			when (/project/)	{ carp "利用方法を調べること($switchOffice)。" }
			default	{ carp "新規作成失敗($switchOffice)。" };
		};
	}

	#$self->{object}->{Visible} = -1;	# 可視状態。
	return $self;
}

sub save() {
	my $utf8 = find_encoding('UTF-8');
	my $shiftJIS = find_encoding('Shift-JIS');

	my $self = shift;
	my $filename = shift;

	$self->{object}->{DisplayAlerts} = 0;	# 上書き保存の問い合わせをせずに上書く。
	if( $filename ) {
		# 相対パスで指定する。
		my $dirFilename = File::Spec->rel2abs( $filename );	# Path取得。
		#say "Path->$dirFilename";
		#my($volume, $dir, $file) = File::Spec->splitpath( $dirFilename );
		#say "filename->$file";
		#$self->{userSpecOffice}->SaveAs($filename);	# 別名保存。
		$self->{userSpecOffice}->SaveAs($dirFilename);	# 別名保存。
	}
	else{
		$self->{userSpecOffice}->Save();	# 上書き保存。
	}
	$self->{object}->{DisplayAlerts} = 1;
}

sub excelRange() {
	# A1形式・R1C1形式の対応は厳しいため、オブジェクトを返すことにする(呼び出し側で対応すること)。
	#	引数の扱いは、シート名のみ受け付ける。
	my $utf8 = find_encoding('UTF-8');
	my $shiftJIS = find_encoding('Shift-JIS');

	my $self = shift;
	my $sheet = shift;	# 対象シート名。
	my $activeSheetname;

	if( defined $sheet == undef ){
		# 引数がない場合、アクティブシートをオブジェクトとして返す。
		return $self->{userSpecOffice}->ActiveSheet;
	}

	if( $sheet ) {
		my @workSheet = in $self->{object}->Worksheets();
		foreach my $value ( @workSheet ) {
			$activeSheetname = $value->Name;
			if( "$activeSheetname" eq "$sheet"){
				last;	# break文。
			}
			else{
				undef $activeSheetname;
			}
		}
	}

	if( $activeSheetname ){
		# 指定シートをオブジェクトとして返す。
		return $self->{userSpecOffice}->Worksheets("$activeSheetname");
	}
	else{
		carp "指定シートが存在しない($sheet)。";
	}

}

sub excelCells() {
	my $utf8 = find_encoding('UTF-8');
	my $shiftJIS = find_encoding('Shift-JIS');

	my $self = shift;
	my $row = shift // 1;	# 行
	my $column = shift // 1;	# 列
	my $cellWriteValue = shift;	# セルへの書き込む値。
	#my $sheet = shift // 'ActiveSheet';	# 対象シート名。
	my $sheet = shift;	# 対象シート名。
	my $activeSheetname;
	my $writeOrCreate = shift;	# 指定シートがない場合、基本はエラーになる。
	#my $workSheetname = $self->{userSpecOffice}->Worksheets($sheet)->{Name};
	#my $workSheet = $self->{userSpecOffice}->Worksheets();
	#my @workSheet = in $self->{userSpecOffice}->Worksheets();
	my @workSheet = in $self->{object}->Worksheets();
	#if("$sheet" ne "ActiveSheet") {
	if( $sheet ) {
		foreach my $value ( @workSheet ) {
			#say "value->" . keys %$value;
			#say "value->" . $value->Name;
			$activeSheetname = $value->Name;
			if( "$activeSheetname" eq "$sheet"){
				#say "一致。";
				last;	# break文。
			}
			else{
				#$activeSheetname = undef;
				undef $activeSheetname;
				#$activeSheetname = "$sheet";
			}
		}
	}
	#say $workSheetname->{Name};	処理が固まる。
	#say $workSheetname->Name;	処理が固まる。
	#say "workSheet->" . $workSheet;	処理が固まる。
	#while ( my ($key, $value) = each %$workSheet){	処理が固まる。
	#	say "key($key)->value($value)";
	#}
	#say %$workSheet;	処理が固まる。
	#say 'workSheet(1)->{Name}->' . $workSheet;	固まる。workSheet(1)->{Name}->Win32::OLE=HASH(0x29c0988)
	#my $Enum = Win32::OLE::Enum->new($workSheet);
	#my @sheets = $Enum->All;
	#say '$Enum->' . $$Enum;
	##say '@sheets->' . @sheets;	1
	#while( defined ( my $sheet = $Enum->Next)){
	##while( @sheets ){
	#	#say;
	#	say "sheet->$sheet";
	#}
	##foreach my $value (in $Enum->Next){
	##foreach my $value (in $Enum){
	##	say "value=>" . $$value;
	##}
	#foreach my $value ( @workSheet ){
	#	say "key=>" . keys %$value;# . " " . values %$value;
	#}
	#say "配列" . @workSheet;
	#say "配列key->" . keys %$workSheet;
	#say "配列value->" . values %$workSheet;
	##say "シート名" . $workSheetname . "[" . Win32::OLE->LastError() . "]";
	#Win32::OLE->Option(_NewEnum => 1);
	#my @sheets = @{$workSheet->{_NewEnum}};
	#foreach my $value ( @sheets ){
	#	say "newEnum=>" . $value;
	#}

	if( defined $sheet == undef ){
		$self->{userSpecOffice}->ActiveSheet->Cells($row, $column)->{Value} = "$cellWriteValue";
	}
	elsif( $activeSheetname ){
	#if( defined $activeSheetname or $sheet == undef ){
		#say "指定のワークシート" . $activeSheetname;
		#$self->{userSpecOffice}->$sheet->Cells($row, $column)->{Value} = "$value";
		#my $sheetChange = $self->{userSpecOffice}->Worksheets("$sheet");
		#my $sheetChange = $self->{userSpecOffice}->"$sheet";	コンパイルエラー。
		#my $sheetChange = $self->{userSpecOffice}->$sheet;
		$self->{userSpecOffice}->Worksheets("$activeSheetname")->Cells($row, $column)->{Value} = "$cellWriteValue";
	}
	else{
		if( defined($writeOrCreate) == undef ) {
			# 指定シートがない場合、エラーにする(引数に何も渡されていない)。
			carp "指定シートが存在しない($sheet)。";
		}
		elsif( $writeOrCreate == 0 ) {
			# 引数に0を渡された場合は、アクティブシートを対象にする(指定シートがない場合に限るが)。
			#say "アクティブワークシート" . $activeSheetname . "[" . Win32::OLE->LastError() . "]";
			$self->{userSpecOffice}->ActiveSheet->Cells($row, $column)->{Value} = "$cellWriteValue";
		}
		else{
			#say "指定シートがない場合、新規作成後に書き込む。";
			$self->{userSpecOffice}->Worksheets->Add();	# シートの新規作成。
			#say $self->{userSpecOffice}->ActiveSheet->Name;	成功。
			#$self->{userSpecOffice}->Worksheets->Name = "$activeSheetname";
			#$self->{userSpecOffice}->Worksheets("$sheet")->Name = "$activeSheetname";
			#my $tmpSheet = $self->{userSpecOffice}->ActiveSheet;
			#$tmpSheet->Name = "$activeSheetname";
			#say "$sheet->" . $tmpSheet->Name;
			#$tmpSheet->{Name} = "$sheet";
			#$tmpSheet->{Name} = "$activeSheetname";	完全なコンパイルエラー。
			#$self->{userSpecOffice}->ActiveSheet->{Name} = "$activeSheetname";	完全なコンパイルエラー。
			#$self->{object}->ActiveSheet->Name = "$activeSheetname";	たぶんこの呼び出しは失敗する。

			$self->{userSpecOffice}->ActiveSheet->Cells($row, $column)->{Value} = "$cellWriteValue";	# セルに値を書き込む。
			$self->{userSpecOffice}->ActiveSheet->{Name} = "$sheet";	# シート名の変更。
			#say "Err->" . Win32::OLE->LastError();	# Excelでエラーが発生した場合、ここまで処理が動かない。
		}
	}
}


"以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
