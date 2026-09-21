use v5.24;
use Cwd;
use utf8;
use strict;
no warnings 'experimental::smartmatch';	# switch用警告抑止。

binmode STDOUT, ':encoding(UTF-8)';
binmode STDIN,  ':encoding(UTF-8)';
#binmode STDERR, ':encoding(UTF-8)';	宣言は無駄？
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
use Win32::OLE::Variant;
use File::Basename;
use Encode;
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
	$sec = sprintf "%02d", $sec;	# 秒
	$min = sprintf "%02d", $min;	# 分
	$hour = sprintf "%02d", $hour;	# 時
	$mday = sprintf "%02d", $mday;	# 月の日付
	$mon = sprintf "%02d", $mon;	# 月
	$year = sprintf "%04d", $year;	# 1900年からの年数(ゆえに、上記で加算した)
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
		while( my( $index, $excelBook ) = each @$childExcel ) {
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
	carp "現在WindowsOS専用パッケージ($^O)。" and return unless $^O =~ /MSWin/;

	Win32::OLE->Option(CP=>CP_UTF8);
#say "new" . $self;	# Excel::main	←☆Excel::main->new
#say "new" . ref $self;	# Excel::main	←☆$object->new
	given ( $shiftJIS->encode("\L$switchOffice") ) {
		when ('excel')	{
				if( $self eq 'Excel::main' ) {
					# 新規に呼び出した場合の処理(例：Excel::main->new)。
					$mainHash{switchOffice} = 'Excel.Application';
					$mainHash{excel} = Win32::OLE->new('Excel.Application') or die "${switchOffice}が存在しない。";
					$mainHash{childexcel} = $mainHash{excel}->Workbooks->Add();
					#$mainHash{activePage} = $mainHash{activeWindow}->ActiveSheet;
				}
				elsif( ref $self eq 'Excel::main' and $self->{switchOffice} eq 'Excel.Application' ) {
					# すでに開いた状態で再度開こうとした場合の処理(例：$object->new)。
					say "他のOfficeとの切り替えが行われるように改良する。"
				}
			}
		when ('word')	{
				$mainHash{switchOffice} = 'Word.Application';
				$mainHash{word} = Win32::OLE->new( 'Word.Application') or die "${switchOffice}が存在しない。";
				$mainHash{childword} = $mainHash{word}->Workbooks->Add()
			}
		default	{
			if( $switchOffice and (ref $self) =~ /main/ ){
				my $sjisFilename =  $shiftJIS->encode($switchOffice);
				my $sjisDirFilename = File::Spec->rel2abs( $sjisFilename );	# Path取得。
				my $utf8DirFilename = File::Spec->rel2abs( $switchOffice );	# Path取得。
				my $dirFilename;
				$dirFilename = $sjisDirFilename if( -f $sjisDirFilename );
				$dirFilename = $utf8DirFilename if( -f $utf8DirFilename );
				my $excel = $self->{excel};
				if( $dirFilename and $excel and $self->{switchOffice} eq 'Excel.Application' ) {
					# 引数にファイルを渡され、かつそれがExcelの場合にここの処理を行う。
					my $book = $self->{activeWindow};
					$excel->Workbooks->Add({Template=>$dirFilename});
					$self->{childexcel} = $excel->ActiveWorkbook;
					#$self->{activePage} = $self->{activeWindow}->ActiveSheet;
				}
				else{
					carp "存在しないファイル名($switchOffice)。";
					return "";
				}
			}
			else{
				if( $self->{switchOffice} eq 'Excel.Application' ){
					# 引数に関係なくExcelが主体でこの関数を呼んでいる場合、新規Excelブックを立ち上げる。
					$self->{childexcel} = $self->{excel}->Workbooks->Add();
					#$self->{activePage} = $self->{activeWindow}->ActiveSheet;
				}
				else{
					carp "MS-Office製品名を第1引数に指定すること($switchOffice)。";
					undef $switchOffice;
				}
			}
		};
	};

	$self = ref($self) || $self;
	bless \%mainHash, $self	# インスタンス生成
}

sub open() {
	my $utf8 = find_encoding('UTF-8');
	my $shiftJIS = find_encoding('Shift-JIS');

	my $self = shift;
	my $filename = shift;

	my $userSpecObject;

	my $switchOffice = $self->{switchOffice};
	if( $filename ) {
		# 引数がある場合の処理。
		my $sjisFilename =  $shiftJIS->encode($filename);
		my $sjisDirFilename = File::Spec->rel2abs( $sjisFilename );	# Path取得。
		my $utf8DirFilename = File::Spec->rel2abs( $filename );	# Path取得。
		my $dirFilename;
		$dirFilename = $sjisDirFilename if( -f $sjisDirFilename );
		$dirFilename = $utf8DirFilename if( -f $utf8DirFilename );
		if( $dirFilename ) {
			given ( $shiftJIS->encode("\L$switchOffice") ) {	# specification　要は、ユーザが指定したExcelを起動する。
				#	親オブジェクトからファイルを開く必要がある。
				#		本来、同じファイル名は開けない。しかし、開けているように見える。	todo: 書き込み後別名保存にて確認すること。
				when (/excel/o)	{
						$self->{childexcel} = $self->{excel}->Workbooks->Open( $dirFilename );
						#$self->{activePage} = $self->{activeWindow}->ActiveSheet;
#say "指定されたファイルを開く($dirFilename)。" . $self->{activeWindow}->{Name};
						$self->{activeWindow}
					}
				when (/word/o)	{ $self->{childword} = $self->{word}->Documents->Open( $dirFilename ); }
				when (/access/o)	{ carp "起動方法を調べること($switchOffice)。" }
				when (/powerpoint/o)	{ carp "起動方法を調べること($switchOffice)。" }
				when (/outlook/o)	{ carp "起動方法を調べること($switchOffice)。" }
				when (/onenote/o)	{ carp "利用不可？($switchOffice)。" }
				when (/publisher/o)	{ carp "起動方法を調べること($switchOffice)。" }
				when (/visio/o)	{ carp "起動方法を調べること($switchOffice)。" }
				when (/project/o)	{ carp "起動方法を調べること($switchOffice)。" }
				default	{ carp "不正な引数($switchOffice)。"; return "" };
			};
		}
		else{
			carp "存在しないファイル名($filename)。";
			return "";
		}
	}
	else{
		# 引数がない場合、指定のOfficeを新規起動する。
		given ( $shiftJIS->encode("\L$switchOffice") ) {	# specification　要は、ユーザが指定したOfficeを新規起動する。
			when (/excel/o)	{
				$self->{childexcel} = $self->{excel}->Workbooks->Add();	# 親から子オブジェクト生成。
				#$self->{activePage} = $self->{activeWindow}->ActiveSheet;
			}
			when (/word/o)	{ $self->{childword} = $userSpecObject->Documents->Add(); }
			when (/access/o)	{ carp "利用方法を調べること($switchOffice)。" }
			when (/powerpoint/o)	{ carp "利用方法を調べること($switchOffice)。" }
			when (/outlook/o)	{ carp "利用方法を調べること($switchOffice)。" }
			when (/onenote/o)	{ carp "利用不可？($switchOffice)。" }
			when (/publisher/o)	{ carp "利用方法を調べること($switchOffice)。" }
			when (/visio/o)	{ carp "利用方法を調べること($switchOffice)。" }
			when (/project/o)	{ carp "利用方法を調べること($switchOffice)。" }
			default	{ carp "新規作成失敗($switchOffice)。"; return "" };
		};
	}
}

sub save() {
	# Excelブックを保存する。
	#	第1引数：名前を渡した場合、その名前で別名保存する(ドライブをまたぐことはできない)。
	#	第2引数：すでに開いているブック名を渡した場合、そのブックを対象に保存処理を行う。
	#			もしくは、無名ハッシュを渡した場合、本来のExcelへのオプションと見なし、そのままExcelブックへの引数に渡す。
	#	todo: ドライブをまたぐ保存ができない。
	my $utf8 = find_encoding('UTF-8');
	my $shiftJIS = find_encoding('Shift-JIS');

	my $self = shift;
	my $filename = shift;
	my $bookname = shift;
	my $book = $self->{activeWindow};	# アクティブブックを保存する。
	my $excel = $self->{excel};

	if( $bookname and ref $bookname ne 'HASH') {
		my @books = $self->excelBooksname();
		while( my($index, $value) = each @books ) {
			if( $bookname eq $value ) {	# ものすごく無駄な処理に思える(冗長というか重複というか何というか、、、)。
				$book = $self->{childexcel}->[$index];
				last;
			}
		}
	}

	$excel->{DisplayAlerts} = 0;	# 上書き保存の問い合わせをせずに上書く。
	if( $filename ) {
		$filename =  $shiftJIS->encode($filename);
		unless( File::Spec->file_name_is_absolute( $filename ) ) {
			# 相対Pathで指定を受けた場合の処理。
			$filename = File::Spec->rel2abs( $filename );	# 相対Pathから絶対Pathに変換。
		}

		my @dirs = File::Spec->splitdir( $filename );	# ディレクトリ取りだし(末尾のファイル名と思わしきものは別途待避)。
		my $file = pop @dirs;	# ファイル名部分を待避(末尾の文字列を取り出し)。
		$filename = File::Spec->catdir( @dirs );
		if( -d $filename ) {
			$filename = File::Spec->catdir( $filename, $file );
		}
		else{
			carp "存在しないディレクトリ($filename)。";
			return "";
		}
		if( ref $bookname eq 'HASH' ) {
			$bookname->{FileName} = $filename;
			$book->SaveAs( $bookname );	# 別名保存。
		}
		else{
			$book->SaveAs( $filename );	# 別名保存。
		}
	}
	elsif( ref $bookname eq 'HASH' ) {
		$book->SaveAs( $bookname );	# 別名保存。
	}
	else{
		$book->Save();	# 上書き保存。
	}
	$excel->{DisplayAlerts} = 1;
}

sub close {
	# 問答無用で終了する(保存しない)。
	my $utf8 = find_encoding('UTF-8');
	my $shiftJIS = find_encoding('Shift-JIS');

	my $self = shift;
	my $save = shift;	# セーブ可否(通常1を指定)。
	my $arg2 = shift;	# 終了対象のブック名。

	my $childOffice = $self->{activeWindow};

	if( Win32::OLE->LastError() ) {
		my $errMas = $utf8->decode(Win32::OLE->LastError());
		say "<$errMas>"
	}

	my $switchOffice = $self->{switchOffice};
	given ( $shiftJIS->encode("\L$switchOffice") ) {
		when (/excel/o)	{
			my @books = $self->excelBooksname();
			my $activebook = $self->excelBookname();
			my $excel = $self->{excel};
			my ($index, $value);
			if( $arg2 ) {
				while( ($index, $value) = each @books ) {
					if( $arg2 eq $value ) {
						$childOffice = $self->{childexcel}->[$index];
						last;
					}
				}
			}
			$excel->{DisplayAlerts} = 0;	# 上書き保存の問い合わせをせずに上書く。
			if( $childOffice->{Saved} == 0 ) {
				if( $save ) {
					$childOffice->Save();	# 上書き保存。
				}
				else{
					$childOffice->SaveAs("C:\\Windows\\Temp\\yyyy");	# バックアップ。
				}
			}
			$childOffice->Close(0);	# Excelブック終了。
			#$self->{activeWindow} = $self->{childexcel}->[$index-1];	# 次のブックを一時的に設定する。
			$excel->{DisplayAlerts} = 1;
			undef $self->{activePage};
			if( $value ) {
				# ここは、第2引数で指定されたブックを終了した後始末。
				splice @{$self->{childexcel}}, $index, 1;	# 配列要素自体を削除(現在1つのみ削除する)。
				if( $index and scalar @books > 0 ) {
					# 先頭のブックを削除および全体のブックが2つ以上開いている場合、2つ目を指定する。
					$self->{activeWindow} = $self->{childexcel}->[1];	# 複数開いているブックから1つ新しく開いたブックをアクティブにする。
				}
				else{
					$self->{activeWindow} = $self->{childexcel}->[$index-1];	# 複数開いているブックから1つ新しく開いたブックをアクティブにする。
				}
				#$self->{activePage} = $self->activeSheet();
			}
			else{
				while( ($index, $value) = each @books ) {
					# いくら必要とは言え、上記と重複した処理を作るのは嫌悪するな。
					if( $activebook eq $value ) {
						if( $index-1 >= 0 ) {
#say "1index($index)--->value($value)$activebook";
							# botu	$self->{activeWindow} = $self->selectbook($index-1);	# 複数開いているブックから1つ新しく開いたブックをアクティブにする。
							$self->{activeWindow} = $self->{childexcel}->[$index-1];	# 複数開いているブックから1つ新しく開いたブックをアクティブにする。
#say "2index($index)--->value($value)$activebook(開き直したアクティブブック名：" . $self->{activeWindow}->{Name} . ")";
							$self->{activePage} = $self->activeSheet();
							splice @{$self->{childexcel}}, $index, 1;	# 配列要素自体を削除(現在1つのみ削除する)。
						}
						last;
					}
				}
			}
			unless( $self->{activePage} ) {
				# そもそもブックが何もない場合、何もできない。
				$self->{activeWindow} = $self->{excel};
				$self->{activePage} = "Excelオブジェクトそのもの";
				carp "他に開いているExcelブックはない。";
			}
		}
		when (/word/o)	{ $childOffice->ActiveWindow->Close(); }
		when (/access/o)	{ say "close方法を調べること($switchOffice)。"; }
		when (/powerpoint/o)	{ say "close方法を調べること($switchOffice)。"; }
		when (/outlook/o)	{ say "close方法を調べること($switchOffice)。"; }
		when (/onenote/o)	{ carp "close失敗？($switchOffice)。" }
		when (/publisher/o)	{ say "close方法を調べること($switchOffice)。"; }
		when (/visio/o)	{ say "close方法を調べること($switchOffice)。"; }
		when (/project/o)	{ say "close方法を調べること($switchOffice)。"; }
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
				#splice @{$self->{childexcel}}, $index, 1;
				$excelBook->Close(0);	# 終了。
			}
			undef @{$self->{childexcel}};
			$self->{excel}->{DisplayAlerts} = 1;
			$self->{excel}->Quit();	# Excel本体ごと終了。
			undef $self->{activePage};
			undef $self->{activeWindow};
			undef $self->{switchOffice};
			undef $self->{childexcel};
			undef $self->{excel};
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

my $excelSheetmove = sub {
	# Excelシートを移動する。
	my $self = shift;
	my $activeSheetname = shift;
	my $movesheet = shift;
	my $flag = shift;

	my $book = $self->{activeWindow};

	if( ref $activeSheetname eq 'ARRAY' and $flag and $movesheet ) {
	#if( ref $activeSheetname eq 'ARRAY' and $flag ) {
		# 複数シートの移動。
#say "移動関数(" . @$activeSheetname . ")flag($flag)movesheet($movesheet)";
		$book->Sheets($activeSheetname)->Move({ $flag=>$movesheet });
	}
	elsif( $activeSheetname eq 'HASH' and $flag and $movesheet ) {
		# リファレンス指定での移動。
#say 'リファレンス移動？' . $activeSheetname;
		$book->Sheets($activeSheetname)->Move({ $flag=>$movesheet });
	}
	elsif( $flag and $movesheet ) {
		# 通常移動。
#say $activeSheetname->{Name} . '通常移動？' . ref $activeSheetname;
		$book->Sheets("$activeSheetname->{Name}")->Move({ $flag=>$movesheet });
	}
	elsif( ref $activeSheetname eq 'ARRAY' ) {
		# 新規Excelブックに移動。
#say "移動関数(" . @$activeSheetname . ")ブック名：" . $book->{Name};
		$book->Sheets( $activeSheetname )->Move();
	}
	else{
		# 新規Excelブックに移動。
#say "移動関数(新規Excelブックに移動)$activeSheetname->{Name}";
		$book->Sheets("$activeSheetname->{Name}")->Move();
	}
};

my $sheetdelete = sub {
	my $self = shift;
	my $deletesheet = shift;
	my $flag = shift;
	my $book = $self->{activeWindow};

	$book->Sheets("$deletesheet->{Name}")->Delete();
};

my $excelSheetcopy = sub {
	# Excelシートを複製する。
	my $self = shift;
	my $activeSheetname = shift;
	my $copysheet = shift;
	my $flag = shift;

	my $book = $self->{activeWindow};

	if( ref $activeSheetname eq 'ARRAY' and $flag and $copysheet ) {
		# 複数シートの移動。
		$book->Sheets($activeSheetname)->Copy({ $flag=>$copysheet });
	}
	elsif( ref $activeSheetname eq 'ARRAY' and !$flag and !$copysheet ) {
		# 複数シートの移動。
		$book->Sheets($activeSheetname)->Copy();
	}
	elsif( $flag and $copysheet ) {
		# 通常移動。
		$book->Sheets("$activeSheetname->{Name}")->Copy({ $flag=>$copysheet });
	}
	else{
		# 新規Excelブックにコピー。
		$book->Sheets("$activeSheetname->{Name}")->Copy();
	}
};

sub excelBackup() {
	# 第1引数：バックアップファイル名などを指定する(Path付き可)。
	# todo: まっさらな新規Excelブックの場合は、利用不可(使えるようにしたい)。
	my $utf8 = find_encoding('UTF-8');
	my $shiftJIS = find_encoding('Shift-JIS');

	my $self = shift;
	my $filename = shift;
	my $excel = $self->{excel};
	my $book = $self->{activeWindow};

	$excel->{DisplayAlerts} = 0;	# 上書き保存の問い合わせをせずに上書く。
	my @today = $localtoday->();	# 実行時間を取得
	my @known = $self->excelBookname();	# フルPath。
	my $reg = qr/\.[^\.]+$/;	# 拡張子を抜き出す正規表現。
	my $xlsx = (fileparse( $known[-1], $reg ))[2];	# Basenameパッケージ内の関数からの拡張子抜きだし。
	if( $filename ) {
		$filename =  $shiftJIS->encode($filename);
		unless( File::Spec->file_name_is_absolute( $filename ) ) {
			# 相対Pathで指定を受けた場合の処理。
			$filename = File::Spec->rel2abs( $filename );	# 相対Pathから絶対Pathに変換。
		}
		my $file;
		if( -d $filename ) {
			# 引数が、ディレクトリだけの場合ファイル名を既存ファイル名から取得する。
			$file = (fileparse( $known[-1], $xlsx ))[0];	# Basenameパッケージ内の関数から拡張子を除いたファイル名の取り出し。
			$filename = File::Spec->catdir( $filename, "$file$today[0]$today[1]$today[2]$today[3]$today[4]$today[5]" );
		}

		my @dirs = File::Spec->splitdir( $filename );	# ディレクトリ取りだし(末尾のファイル名と思わしきものは別途待避)。
		$file = pop @dirs;	# ファイル名部分を待避(末尾の文字列を取り出し)。
		$filename = File::Spec->catdir( @dirs );

		if( -d $filename ) {
			# ファイル名附きの絶対Pathからファイル名を取り除いた状態のディレクトリに対する処理。
			unless( $file =~ $reg ) {
				# 引数値に拡張子が付いていない場合、末尾に付与する。
				$file = "${file}${xlsx}";
			}
			$filename = File::Spec->catdir( $filename, "$file" );
		}
		else{
			carp "存在しないディレクトリ($filename)。";
			return "";
		}
		$book->SaveCopyAs( $filename );	# 別名保存。
	}
	else{
		my $mybook = pop @known;

		my ($file) = fileparse( $mybook, $xlsx );	# Basenameパッケージ内の関数から拡張子を除いたファイル名の取り出し。
		my $backupfilename = File::Spec->catdir( @known, "$file$today[0]$today[1]$today[2]$today[3]$today[4]$today[5]" );
		#say "保存Path：${backupfilename}${xlsx}";
		$book->SaveCopyAs("${backupfilename}${xlsx}");
	}
	$excel->{DisplayAlerts} = 1;
}

sub excelRangeFormulafuncinsert() {
	#		書き直しが必要。
	#				関数として使い物にならない。

	# 第1引数の範囲を元に計算する。
	# その計算式を第2引数のセルに埋め込む。
	# また、計算結果を呼び出し元に返す。
	my $utf8 = find_encoding('UTF-8');
	my $shiftJIS = find_encoding('Shift-JIS');

	my $self = shift;
	my $formula = shift;	# 範囲
	my $range = shift;	# セルへの挿入場所。
	my $excel = $self->{excel};
	my $book = $self->{activeWindow};
	my $sheet = $self->{activePage};

	my $retCalc = $excel->{WorksheetFunction}->Sum($sheet->Range("$formula"));	# 計算結果
	$sheet->Range($range)->{NumberFormat} = "G/標準";	#"General"	←☆英語設定ではエラーになる(@に置き換えられてしまう)。
	my $general = $sheet->Range($range)->{NumberFormatLocal};
	if( "$general" ne "G/標準" ) {	# 確認できないため、この比較で合っているのかわからない。
		$sheet->Range($range)->{NumberFormat} = "General";	# 保険として設定。
	}
	$sheet->Range($range)->{Value} = "=sum($formula)";

	return $retCalc;
}

sub selectbook() {
	# アクティブブックの切り替え。
	my $utf8 = find_encoding('UTF-8');
	my $shiftJIS = find_encoding('Shift-JIS');

	my $self = shift;
	my $bookname = shift;	# 引数として受取(この引数のブックに切り替える)。
	my $excels = $self->{childexcel};
	my $activeBook = $self->{activeWindow};	# いちおうバックアップ。

	unless( defined $bookname ) {
		carp "引数必須(切り替えるブック名を指定すること)。";
		return $activeBook
	}

	$self->{activeWindow} = "";
	$self->{activePage} = "";
	foreach my $book ( @$excels ) {
		if( $bookname eq $book->{Name} ) {
			# todo: アクティブシート処理の更新必須。
			$self->{activeWindow} = $book;
			$self->{activePage} = $self->{activeWindow}->ActiveSheet;
			last;
		}
	}
	if( $self->{activeWindow} eq "" and $bookname =~ /^[\d]+$/ ) {
		# 上記のブック名がなく、渡された引数が数字の場合、ブック番号と判断する。
		my $sheetCount = $self->excelSheetsname($activeBook->{Name});
		#my $sheetCount = $self->excelSheetsname();
#say "選択したブック($bookname)を開く($sheetCount)(" . $activeBook->{Name} . ")。";
		if( $bookname < $sheetCount ) {
			$self->{activeWindow} = $self->{childexcel}->[$bookname];
#			$self->{activePage} = $self->{activeWindow}->ActiveSheet;
		}
	}
	if( $self->{activeWindow} eq "" ){
		$self->{activeWindow} = $activeBook;
		$self->{activePage} = $self->{activeWindow}->ActiveSheet;
		carp "存在しないブック名を指定している($bookname)(現在のブック名：$activeBook->{Name}\tシート名：$activeBook->{Name})。";
		return "";
	}
	else{
		$self->{activePage} = $self->{activeWindow}->ActiveSheet;
	}

	return $self->{activeWindow}
}

sub selectsheet() {
	# アクティブシートの切り替え。
	my $utf8 = find_encoding('UTF-8');
	my $shiftJIS = find_encoding('Shift-JIS');

	my $self = shift;
	my $sheetname = shift;	# 引数として受取(この引数のシートに切り替える)。
	unless( defined $sheetname ) {
		carp "引数必須(切り替えるシート名を指定すること)。";
		return $self->{activePage}
	}

	my $book = $self->{activeWindow};
	my @sheets = $self->excelSheetsname();
	my $activeSheet;
	while( my( $index, $sheet ) = each @sheets ) {
		if( $sheetname eq $sheet ) {
			$book->Sheets($index+1)->Select;	# 選択したシートをアクティブにする。
			$self->{activePage} = $book->ActiveSheet;
			#$self->{activePage} = $book->Sheets($index+1);	# 選択したシートオブジェクトを別途保存する。
			$activeSheet = $self->{activePage};
			last;
		}
	}
	if( $activeSheet eq "" and $sheetname =~ /^[\d]+$/ ) {
		# 上記のシート名がなく、渡された引数が数字の場合、シート番号と判断する。
		if( $sheetname < scalar @sheets ) {
			$self->{activeWindow}->Sheets($sheetname)->Select;
			$activeSheet = $self->{activePage};
		}
	}
	unless( $activeSheet ) {
		#botu	my $shiftJIS = encode($shiftJIS, $sheetname);
		#botu	my $shiftJIS = encode($shiftJIS, $sheetname);
		#botu	my $shiftJIS = encode($utf8, $sheetname);
		#botu	my $shiftJIS = decode($shiftJIS, $sheetname);
		#botu	my $shiftJIS = decode($utf8, $sheetname);
		#botu	carp encode($shiftJIS, "指定シートが存在しない($sheetname)。");
		#botu	carp encode($utf8, "指定シートが存在しない($sheetname)。");
		#botu?	carp decode($shiftJIS, "指定シートが存在しない($sheetname)。");
		#botu?	carp decode($utf8, "指定シートが存在しない($sheetname)。");
		#botu	encode shiftJIS	carp encode($shiftJIS, "指定シートが存在しない($sheetname)。");
		#botu	encode shiftJIS	carp encode($utf8, "指定シートが存在しない($sheetname)。");
		#botu	encode shiftJIS	carp decode($shiftJIS, "指定シートが存在しない($sheetname)。");
		#botu	encode shiftJIS	carp decode($utf8, "指定シートが存在しない($sheetname)。");
		#botu	encode utf8	carp encode($shiftJIS, "指定シートが存在しない($sheetname)。");
		#botu	carp encode($utf8, "指定シートが存在しない($sheetname)。");
		carp "指定シートが存在しない($sheetname)。";
		return $self->{activePage}
	}

	return $activeSheet	# シートオブジェクトを返す。
}

sub excelSheetObject() {
	# アクティブシートのオブジェクトを返す。
	#	要は、Excel-VBAのように扱える。
	#	また、存在しないシート名を渡した場合、アクティブシートオブジェクトを返す。
	my $utf8 = find_encoding('UTF-8');
	my $shiftJIS = find_encoding('Shift-JIS');

	my $self = shift;
	my $sheet = shift;
	#$sheet = $self->excelSheetname($sheet);
	my $book = $self->{activeWindow};
	my $excel = $self->{excel};
	my $workSheet;


	if( ref $sheet eq 'HASH' ) {
		# 直接のシートオブジェクトを渡された。
		#my $parentbook = $sheet->Parent();
#say "excelSheetObject関数のハッシュ";
		$self->excelSheetObject($sheet->{Name});
	}
	elsif( ref $sheet eq 'ARRAY' ) {
		# 配列になるため、残念ながらアクティブブック限定にする。
#		foreach my $sheetname ( @$sheet ) {
#			$book->Sheets($sheetname)->Select;	# 選択したシートをアクティブにする。
#		}
		my @sheets = $self->excelSheetsname();
		my @sheet;	# これに存在するシートを入れ直す。
		my ($sheetname, $index);
		while( ( $index, $sheetname ) = each @$sheet ) {
			if( $sheetname ~~ @sheets ) {
				#$sheetname = @{$sheet}[$index];
				#say "aaaaaaaaaaaaaaaaaaaaaaa->$sheetname($index)";
#say "選択シート名：$sheetname";
				#$book->Sheets($sheetname)->Select;	# 選択したシートをアクティブにする。
				push @sheet, $sheetname;
			}
		#	else{
		#		undef $sheetname
		#	}
		}
		$book->Sheets(\@sheet)->Select;	# 選択したシートをアクティブにする。
		#unless( $sheetname ) {
		#	carp "指定シートが存在しない(${$sheet}[$index])。";
		#}
		#$book->Sheets($$sheet[0])->Activate;
		#$excel->ActiveCell->Select;
#say "excelSheetObject関数の配列";
		#$workSheet = $excel;
		#$workSheet = $book;
		#$workSheet = $book->ActiveSheet;
		$workSheet = $excel->ActiveCell;
	}
	elsif( $sheet ) {
#say "excelSheetObject関数の通常処理";
		$workSheet = eval{$book->Sheets($sheet)};
		unless( $workSheet ) {
			# アクティブブックに存在しないシートの場合、他のブックを探す。
			foreach my $thereBook ($excel->Workbooks) {
				$workSheet = eval{$thereBook->Sheets($sheet)};
				if( $workSheet ) {
					# 見つけた場合、抜け出る。
					last;
				}
			}
		}
	}
	else{
		$workSheet = $self->{activePage};
	}

	return $workSheet
}

sub excelBookObject() {
	# アクティブブックのオブジェクトを返す。
	#	要は、Excel-VBAのように扱える。
	#	※存在しないブック名を指定した場合、空が返る。
	my $utf8 = find_encoding('UTF-8');
	my $shiftJIS = find_encoding('Shift-JIS');

	my $self = shift;
	my $book = shift;
	if( $book =~ /^[\d]+$/ ) {
		# 引数のファイル名をブックオブジェクトとして返す。
		undef $book;
		my $excels = $self->{childexcel};
		if( $book <= $excels ) {
			$book = $self->{childexcel}->[$book];
		}
	}
	elsif( $book ) {
		# 引数のファイル名をブックオブジェクトとして返す。
		my $excels = $self->{childexcel};
		undef $book;
		foreach my $tmpbook ( @$excels ) {
			if( $book eq $tmpbook->{Name} ) {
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

sub excelSheetAdd() {
	# シートを追加する。
	#	※アクティブシートの右側に追加していく。
	#	※指定シートなどのような付加価値は付けない。
	#	また、引数に0を渡した場合、シートの追加はしない。
	#	そして、マイナスの場合は、アクティブシートの左側に追加する。
	my $utf8 = find_encoding('UTF-8');
	my $shiftJIS = find_encoding('Shift-JIS');

	my $self = shift;
	my $count = shift // 1;
	my $book = $self->{activeWindow};

	my $newSheet;
	my $before;
	$before = '左側に追加' and $count = abs $count if $count < 0;
	for( my $ii = 0; $count > $ii; $ii++ ) {
		my $moveSheet = $book->ActiveSheet();
		$newSheet = $book->Sheets->Add();
		if( $before ) {
			$excelSheetmove->($self, $newSheet, $moveSheet, 'Before');	# 移動は必須。
		}
		else{
			$excelSheetmove->($self, $newSheet, $moveSheet, 'After');	# 移動は必須。
		}
		$self->{activePage} = $newSheet;
	}

	return $newSheet;
}

sub excelSheetsname() {
	# アクティブExcelブックのシート一覧を取得する。
	#	引数にブックを渡した場合、そのブックを対象に全シートを返す。
	my $utf8 = find_encoding('UTF-8');
	my $shiftJIS = find_encoding('Shift-JIS');

	my $self = shift;
	my $book = shift;
	my @sheets;
	if( $book ) {
		# 存在しないブック名の場合は、空が返る。
		#	0を渡した場合、アクティブブックの全シートを取得する。
		$book = $self->excelBookObject($book);	# 引数のブック名からオブジェクトを取得する。
	}
	else{
		# 引数指定がない場合は、アクティブブックから全シートを取得する。
		$book = $self->{activeWindow};
	}
	if( $book ) {
		@sheets = map{$_->{Name}} in $book->Sheets();
	}

	return @sheets
}

sub excelBooksname() {
	# 開いているブック名一覧を取得する。
	my $utf8 = find_encoding('UTF-8');
	my $shiftJIS = find_encoding('Shift-JIS');

	my $self = shift;
	my $book = shift;
	my $excels = $self->{childexcel};
	my @books = map{$_->{Name}} in $excels;

	if( $book ) {
		# 引数がある場合、その引数のブックオブジェクトを返す。
		while( my($index, $value) = each @books ) {
			if( $book eq $value ) {
				return $self->{childexcel}->[$index];
			}
		}
		if( $book =~ /^[\d]+$/ and scalar @books >= $book ) {
			# 上記のブック名がなく、渡された引数が数字の場合、ブック番号と判断する。
			#	今回の数字は、1から始まることとする。
			return $self->{childexcel}->[($book-1)];
		}
		# 指定ブックが見つからない場合、空を返す。
		return "";
	}

	return @books
}

sub excelInfo() {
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
	if( ref $refbook eq "Win32::OLE" ) {
		# Excelファイルに関する情報を取得する(引数がExcel-Bookオブジェクトの場合)。
		unless( $excel->{Name} eq $refbook->Parent()->{Name} ) {
			# Excel本体の名前と渡された引数の親オブジェクトの名前が違う場合に親オブジェクトに変換する。
			$refbook = $refbook->Parent();
		}
		foreach my $value ( @$item ) {
			push @info, $refbook->BuiltinDocumentProperties->$value->{Value};
		}
		push @info, "$today[0]/$today[1]/$today[2]($wwday) $today[3]:$today[4]:$today[5]";
	}
	elsif( $refbook ) {
		# Excelファイルに関する情報を取得する(引数がExcel-Bookオブジェクトの場合)。
		my @books = $self->booksname();
		# 以下のプログラム美しくない。	todo: 書き換える。
		my $tmpbook = $refbook;
		undef $refbook;
			foreach my $value ( @books ) {
				if( $tmpbook eq $value ) {
					$refbook = $self->excelBookObject($tmpbook);
					last;
				}
			}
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
			when ('16.0')	{ $version = 'Excel 2016or2019orMS365'; }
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

sub perlProgram() {
	# 現在のプログラム場所とプログラム名を返す。
	my $utf8 = find_encoding('UTF-8');
	my $shiftJIS = find_encoding('Shift-JIS');

	my $self = shift;
	my $excel = $self->{excel};
	my $book = $self->{activeWindow};

	$shiftJIS->decode(File::Spec->rel2abs( $0 ));	# フルPath取得(Perlプログラム名の取得)。
}

sub excelBookname() {
	# アクティブExcelブック(ファイル)名を取得する。
	my $utf8 = find_encoding('UTF-8');
	my $shiftJIS = find_encoding('Shift-JIS');

	my $self = shift;
	my $book = $self->{activeWindow};

	my ($volume, $directories, $file) = eval{File::Spec->splitpath( $book->FullName )};	# 三分割。
	my @dirfileParts = eval{File::Spec->splitdir( $book->FullName )};	# ボリューム・それぞれのディレクトリ・ファイル名に分割。

	return @dirfileParts if wantarray();
	return $file if defined(wantarray());
}

sub excelSheetname() {
	my $utf8 = find_encoding('UTF-8');
	my $shiftJIS = find_encoding('Shift-JIS');

	my $self = shift;
	my $sheet = shift;
	my $book = $self->{activeWindow};
	if( $sheet ) {
		# 引数がある場合、そのシート名を返す(存在しない場合は空を返す)。
		$sheet = eval{$book->Sheets($sheet)};
	}
	else{
		$sheet = $self->{activePage};
	}
	my $sheetname = eval{$sheet->{Name}};

	return $sheetname
}

sub excelRange() {
	# A1形式・R1C1形式の対応は厳しいため、シートオブジェクトを返すことにする(呼び出し側で対応すること)。
	#	引数の扱いは、シート名のみ受け付ける。
	my $utf8 = find_encoding('UTF-8');
	my $shiftJIS = find_encoding('Shift-JIS');

	my $self = shift;
	my $sheet = shift;	# 対象シート名。
	#	my $excel = $self->{excel};
	#	my $book = $self->{activeWindow};
	#
	#	my $activeSheetname;
	#
	#	if( defined $sheet == undef ){
	#		# 引数がない場合、アクティブシートをRangeオブジェクトとして返す。
	#		return $book->ActiveSheet;
	#	}
	#
	#	if( $sheet ) {
	#		my @workSheet = in $book->Sheets();
	#		foreach my $value ( @workSheet ) {
	#			$activeSheetname = $value->Name;
	#			if( "$activeSheetname" eq "$sheet"){
	#				last;	# break文。
	#			}
	#			else{
	#				undef $activeSheetname;
	#			}
	#		}
	#	}
	#
	#	if( $activeSheetname ){
	#		# 指定シートをRangeオブジェクトとして返す。
	#		return $book->Sheets("$activeSheetname");
	#	}
	#	else{
	#		carp "指定シートが存在しない($sheet)。";
	#		return "";	# 空文字列で返せないぞ？
	#	}
	$self->excelSheetObject($sheet);
}

sub activeBook() {
	# ブックオブジェクトを返す。
	my $utf8 = find_encoding('UTF-8');
	my $shiftJIS = find_encoding('Shift-JIS');

	my $self = shift;

	return $self->{activeWindow}
}

sub activeSheet() {
	# アクティブシートオブジェクトを返す。
	my $utf8 = find_encoding('UTF-8');
	my $shiftJIS = find_encoding('Shift-JIS');

	my $self = shift;
	my $book = $self->{activeWindow};

	return eval{$book->ActiveSheet}
}

sub excelSheetcopy() {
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
		my $activeBook = $self->excelBookObject();
		my $activeSheet = $self->sheetname;
		my $copysheet = $self->sheetObject();	# アクティブExcelブックのシートオブジェクトを取得

		$excelSheetcopy->($self, $copysheet);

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
				if( $sortarg1[-1] <= scalar @sheets and scalar @tmpsheets <= scalar @sheets and $sortarg1[-1] =~ /^[\d]+$/ ) {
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
				carp "存在しないシート名(第1引数：$arg1)(" . $self->excelBookname() . ")。";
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
				carp "存在しないシート名(第2引数：$arg2)(" . $self->excelBookname() . ")。";
				return ""
			}
		}
		$flag = $argValue;
		$excelSheetcopy->($self, $copysheet, $newsheet, $flag)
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
		$self->excelSheetcopy($copysheet, $newsheet, $flag)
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
		$self->excelSheetcopy($copysheet, $newsheet, $flag)
	}

	# 戻り値は、移動後のExcelオブジェクトを返す(この戻り値を取得しない場合、移動後のシートを扱うすべがなくなる)。
	#	シート移動メソッドとは異なる戻り値になるため、今回の戻り値は必ず受け取る必要がある。

}

sub excelSheetdelete() {
	# アクティブシートを削除する(引数がある場合はそれを消す)。
	#	todo: 引数に配列で受け取る場合の対処をする？
	my $utf8 = find_encoding('UTF-8');
	my $shiftJIS = find_encoding('Shift-JIS');

	my $self = shift;
	my $sheet = shift;	# 第1引数へのシート名指定がある場合、指定のシートを削除する(配列は受け取れないため、リファレンス化しておく必要がある)。
	my $excel = $self->{excel};
	my $book = $self->{activeWindow};
	my $deleteSheet = $self->excelSheetObject( $sheet );
	#my @sheets = $self->excelSheetsname();
#say "引数シート：$sheet($deleteSheet->{Name})";

	#if( scalar @sheets <= 1 ) {
	if( $self->excelSheetsname() <= 1 ) {
		# Excelブックに1つのシートのみ存在し、それを削除しようとした場合、エラーになる。
		carp "シート削除の条件が未達成。";
		return $deleteSheet
	}
	#if( $activeSheet ) {
	#	$deleteSheet = $book->Sheets($activeSheet);
	#}
	#else{
	#	$deleteSheet = $book->ActiveSheet;
	#}
#	my $homeSheet;
#	if( $sheet eq $deleteSheet->{Name} ) {
#		# 指定シートがある場合、削除後のシートは動かさない。
#		$homeSheet = $book->ActiveSheet->{Next};
#		unless( $homeSheet ) {
#			$homeSheet = $book->ActiveSheet->{Previous};
#		}
#		$self->selectsheet($homeSheet->{Name});
#say "ここにくる？";
#	}

	$excel->{DisplayAlerts} = 0;	# 削除問い合わせをせずにシート削除。
	if( $deleteSheet ) {
		$sheetdelete->($self, $deleteSheet);	# 削除。
		$self->{activePage} = $book->ActiveSheet;
		#$self->selectsheet($homeSheet->{Name});
		#return $homeSheet;
	}
	elsif( ref $sheet eq 'ARRAY') {
		foreach my $del ( @$sheet ) {
			$deleteSheet = $self->excelSheetObject( $del );
			$sheetdelete->($self, $deleteSheet) if $deleteSheet;	# 削除。
		}
		$self->{activePage} = $book->ActiveSheet;
	}
	else{
		carp "指定($sheet)シートが存在しない。";
	}
	$excel->{DisplayAlerts} = 1;

	return $self->{activePage};
}

sub excelSheetmove() {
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
	my $excel = $self->{excel};
	my $book = $self->{activeWindow};

	unless( defined $arg1 ) {
		# 引数がない場合、アクティブシートを新規Excelブックに移動する。
		my $activeBook = $self->excelBookObject();
		my $activeSheet = $self->excelSheetname;
		my $movesheet = $self->excelSheetObject();	# アクティブExcelブックのシートオブジェクトを取得

		$excelSheetmove->($self, $movesheet);
		$self->{childexcel} = $self->{excel}->ActiveWorkbook;
		#$self->{activePage} = $self->{childexcel}->[($#{$self->{childexcel}})];

#say "引数がない。";
		return $activeBook;
	}
	elsif( ref $arg1 eq 'ARRAY' and !$arg2 and !$arg3 ) {
#say "第1引数のみ存在する。";
		my @tmpsheets;
		my $activeBook = $self->excelBookObject();
		my @sheets = $self->excelSheetsname();	# 全シート取得。
		#		while( my($index, $value) = each @sheets ) {
		#			#if( $arg1->[$index] eq $value ) {
		#			if( $arg1->[$index] ~~ @sheets ) {
		#				#push @tmpsheets, $value;
		#				push @tmpsheets, $arg1->[$index];
		#			}
		#			else{
		#				carp "存在しないシート($arg1->[$index])。";
		#			}
		#		}
		while( my($index, $value) = each @$arg1 ) {
			if( $value ~~ @sheets ) {
				push @tmpsheets, $value;
			}
			else{
				carp "存在しないシート($value)。";
			}
		}
		if( scalar @tmpsheets == scalar @sheets ) {
			# 配列内容が全シートの場合、新規ブックに移動する(正確にはコピー後ブックを閉じる)。
			#$excelSheetmove->($self, \@tmpsheets);
			#$excelSheetcopy->($self, $movesheet, $newsheet, $flag);
			$excelSheetcopy->($self, \@tmpsheets);
#say "1すべてのシートを移動した。。。現在のブック名--->" . $self->excelBookname();
			$self->close;
			#my $parentbook = $book->ActiveSheet;
			#$parentbook = $self->selectbook($parentbook->{Name});	# アクティブブック変更。
#say "2すべてのシートを移動した。。。現在のブック名--->" . $self->excelBookname();
			$self->{childexcel} = $excel->ActiveWorkbook;	# アクティブブック変更。
#say "3すべてのシートを移動した。。。現在のブック名--->" . $self->excelBookname();
			return $activeBook
		}
		else{
			$excelSheetmove->($self, \@tmpsheets);
			$self->{childexcel} = $self->{excel}->ActiveWorkbook;
			return $activeBook;
		}
	}
	elsif( $arg1 =~ 'HASH' and !$arg2 and !$arg3 ) {
		my $activeBook = $self->excelBookObject();
		my $movesheet;
		if( $arg1->{Name} ) {
			# シートが存在すると判断する。
			$movesheet = $self->excelSheetname($arg1->{Name});
#say "同じブックにアクティブシートを移動する(movesheet：$movesheet)($arg1->{Name})。" . $activeBook->{Name};
			my $activeSheet = $self->excelSheetObject();
			if( $movesheet ) {
				# アクティブブックにシートが存在する。
			}
			else{
				# 別ブックにシートが存在する。
				my $parentbook = $arg1->Parent();
				$movesheet = $parentbook->Sheets($arg1->{Name});
#say "別ブックにアクティブシートを移動する(activeSheet：$activeSheet->{Name})(movesheet：$movesheet->{Name})($arg1->{Name})。" . $activeBook->{Name};
			}
			$self->excelSheetmove($activeSheet, $movesheet, 'After');
			#$self->{activeWindow} = $activeBook;
			$self->{activePage} = $self->{activeWindow}->ActiveSheet;
		}
		else {
			carp "存在しないシート移動指定(すでに削除済みが予想される)。";
			return ""
		}
		$activeBook = $self->excelBookObject();
		#$self->{activeWindow} = $activeBook;
		#$self->{activePage} = $activeBook->ActiveSheet;
#say "どうやったらオブジェクトを返せる？" . $activeBook;
		return $activeBook;
	}
	elsif( $arg1 and !$arg2 and !$arg3 ) {
		# 第1引数だけが存在する場合に限定する。
		my $activeBook = $self->excelBookObject();
		my $activeSheet = $self->excelSheetObject();
		my $movesheet = $self->excelSheetObject($arg1);

		if( $activeSheet->{Name} eq $movesheet->{Name} ) {
			# 引数名とアクティブシート名が一致した場合、新規Excelブックに移動する。
			#	※この挙動は、ExcelのVBAで確認する必要がある。
			#$self->excelSheetmove($movesheet)
			$self->excelSheetmove();
#say "アクティブシートを別ブックに移動。";
		}
		elsif( $movesheet ) {
#say "シートを移動する($movesheet->{Name})($activeSheet->{Name})。";
			# 移動基準のシート名が存在する場合、そのシートの右側にアクティブシートを移動する。
			#$excelSheetmove->($self, $activeSheet, $movesheet, 'After');
			$self->excelSheetmove($activeSheet, $movesheet, 'After');
		}
		else{
			carp "存在しないシート名(第1引数：$arg1)(" . $self->excelBookname() . ")。";
		}

		return $activeBook;
	}

	# 以降は、引数が存在する前提の処理。
	my $argIndex;
	my $argValue;
	my $reg = qr/(?<fm>first)|(?<bm>before|前|左)|(?<am>after|後|右)|(?<lm>last)/i;	# 移動先の指定確認。
	while( ($argIndex, $argValue) = each @arg ) {
#say "正規表現でのフラグ確認：flag($argValue)reg($reg)";
		if( $argValue =~ $reg ) {
			# 引数に移動指定が含まれていることになる。
			#$reg = "$+{bm}$+{am}$+{fm}$+{lm}";
			$argValue = "$+{bm}$+{am}$+{fm}$+{lm}";
			undef $reg;
			last;
		}
	}
#		if( "$argValue" eq "$reg" ) {
#			$argValue = "Before";
#say "引数3つ：flag($argValue)reg($reg)";
#		}
#		elsif( "$argValue" eq "$reg" ) {
#			$argValue = "After";
#		}
#		elsif( "$argValue" eq "$reg" ) {
#			# 先頭に移動。
#			$argValue = "Before";
#		}
#		elsif( "$argValue" eq "$reg" ) {
#			# 後尾に移動。
#			$argValue = "After";
#		}
#		elsif( $arg3 ) {
#		#if( $reg ) {
		if( $arg1 and $arg2 and $arg3 and $reg ) {
			#carp "第3引数指定不正($arg3)($reg)";
			carp "第3引数指定不正($arg3)";
			return ""
		}

	my $flag;
	my $movesheet;
	my $newsheet;
#say "引数3つ：arg1($arg1->{Name})arg2($arg2->{Name})arg3($arg3)";
	if( $argIndex == 2 and $argValue ) {
#say "引数3つ：flag($flag)movesheet($movesheet)argValue($argValue)$arg2";
		my @tmpsheets;
		my @sheets;
#say "第2引数のシート：$arg2";
		# 第3引数に移動指定が存在する。
		if( ref $arg1 eq 'ARRAY' ) {
#say "arg1($arg1->{Name})";
			# 配列の場合、中身を確認する。
			@sheets = $self->excelSheetsname();	# 全シート取得。
			#while( my($index, $value) = each @sheets ) {
			while( my($index, $value) = each @$arg1 ) {
				#if( $arg1->[$index] eq $value ) {
				if( $value ~~ @sheets ) {
					push @tmpsheets, $value;
				}
			}
			$movesheet = \@tmpsheets;
			if( scalar @tmpsheets <= 0 ) {
				# 配列内容をシート番号扱い。
				my @sortarg1 = sort {$a <=> $b} @$arg1;
				if( $sortarg1[-1] <= scalar @sheets and scalar @tmpsheets <= scalar @sheets and $sortarg1[-1] =~ /^[\d]+$/ ) { #and scalar @tmpsheets == scalar @$arg1 ) {
					#	その条件1：移動対象シートが存在しないこと。
					#	その条件2：配列最後の数字が全シート数より等しいか小さいこと。
					#	その条件3：移動対象シートが全シートより等しいか小さいこと。
					#	その条件4：配列最後の数字が数字であること。
					$movesheet = $arg1;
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
			$movesheet = $arg1;
		}
		elsif( $arg1 ) {
			# 直接のシート名指定だと判断する。
			$movesheet = $self->excelSheetObject($arg1);
			if( $movesheet ) {
				carp "存在しないシート名(第1引数：$arg1)(" . $self->excelBookname() . ")。";
				return ""
			}
		}
		if( ref $arg2 eq 'ARRAY' ) {
			# 配列の場合、異常と判断する。
			carp "第2引数は複数シートを受け付けない(奇天烈な終了)。";
			return ""
		}
		elsif( $arg2 =~ /HASH/ and $arg2->{Name} ) {
			# 通常のシート指定だと判断する。
			$newsheet = $arg2;
		}
		elsif( $arg2 ) {
			# 直接のシート名指定だと判断する。
			$newsheet = $self->excelSheetObject($arg2);
			unless( $newsheet ) {
				if( $arg2 =~ /HASH/ ) {
					carp "存在しない第2引数シート(ブック名：" . $self->excelBookname() . ")。";
				}
				else{
					carp "存在しないシート名(第2引数：$arg2)(" . $self->excelBookname() . ")。";
				}
				return ""
			}
		}
		$flag = $argValue;
		#if( scalar @tmpsheets == scalar @sheets ) {
		if( ref $arg1 eq 'ARRAY' and scalar @tmpsheets == scalar @sheets ) {
			# 配列内容が全シートの場合、新規ブックに移動する(正確にはコピー後ブックを閉じる)。
#say "コピー関数呼び出し(movesheet：$movesheet->{Name})($newsheet->{Name})(flag：$flag)。" . @tmpsheets;
			$excelSheetcopy->($self, $movesheet, $newsheet, $flag);
			$self->close;
			my $parentbook = $newsheet->Parent();
			$parentbook = $self->selectbook($parentbook->{Name});	# アクティブブック変更。
			return $parentbook
		}
		else{
			my $moveParentbook = $movesheet->Parent();
			my $newParentbook = $newsheet->Parent();
			if( $moveParentbook->Sheets->{Count} <= 1 ) {
#say "移動関数呼び出し(movesheet：$movesheet->{Name})($newsheet->{Name})(flag：$flag)。" . $moveParentbook->Sheets->{Count};
				$excelSheetcopy->($self, $movesheet, $newsheet, $flag);
				$self->close;
				my $parentbook = $newsheet->Parent();
				#$self->{childexcel} = $excel->ActiveWorkbook;	# アクティブブック変更。
				#$self->{childexcel} = $parentbook;
				$parentbook = $self->selectbook($parentbook->{Name});	# アクティブブック変更。
			}
			else{
				$excelSheetmove->($self, $movesheet, $newsheet, $flag);
			}
			if( ref $arg1 eq 'ARRAY' ) {
				# 指定された配列末尾のシートをアクティブに変更する。
				$self->selectsheet($arg1->[-1]);
			}
		}
	}
	elsif( $argValue ) {
		# ここは、移動指定が存在する前提の処理になる(第3引数への移動指定を除く)。
		#	※引数値が文字列だからこそ判定できた。
		my @sheets = $self->excelSheetsname();	# 全シート取得。
		foreach my $sheetname ( @sheets ) {
			if( $argValue eq $sheetname ) {
				undef $argIndex;	# シート名とかぶる。
				last;
			}
		}
		if( $argIndex == 0 ) {
			# 第1引数に移動指定が存在する。
			$movesheet = $self->excelSheetObject();	# アクティブシートを移動させる。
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
				$newsheet = $self->excelSheetObject();	# アクティブシートに移動させる。
			}
			else{
				$movesheet = $self->excelSheetObject();	# アクティブシートを移動させる。
				$newsheet = $arg1;
			}
			$flag = $argValue;
		}
		else{
			# 移動指定取り消し。
			if( $arg1 ) {
				# 第1引数のみ存在する(シート名として)。
				$movesheet = $self->excelSheetObject();	# アクティブシートを移動させる。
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
		$self->excelSheetmove($movesheet, $newsheet, $flag)
	}
	else{
		# ここは、移動指定が存在しない前提の処理になる。
		#	※引数値が文字列ではない可能性があるため。
		#	引数が1つ以下の場合はここにこない。
		my @tmpsheets;
		my @sheets = $self->excelSheetsname();	# 全シート取得。
		if( $argIndex == 0 ) {
			# 第1引数に何かしらの引数が存在する。

			if( ref $arg1 eq 'ARRAY') {
				while( my($index, $value) = each @$arg1 ) {
					if( $value ~~ @sheets ) {
						push @tmpsheets, $value;
					}
					else{
						carp "存在しないシート($value)。";
					}
				}

				# todo: ここの処理は重複するため、削除などの書き換えが必要。
				#$movesheet = $arg1;
				$movesheet = \@tmpsheets;
#				undef $newsheet;
#				if( $arg2 ~~ @sheets ) {
#					$newsheet = $arg2;
#				}
#				#elsif( $arg2 =~ /HASH/ and $arg2->{Name} ) {
#				elsif( $arg2 =~ /HASH/ ) {
#					# 通常のシート指定だと判断する。
					$newsheet = $arg2;
#say "ここに来るのか？$newsheet(@tmpsheets)$arg2->{Name}($arg2)";
#				}
				#undef $flag;
				#unless( $flag ) {
#say "ここに来るのか？$newsheet(@tmpsheets)";
#				if( $newsheet ) {
					$flag = 'After';
#				}
#				else{
#					if( $arg2 =~ /HASH/ ) {
#						carp "存在しない第2引数シート(" . $self->excelBookname() . ")。";
#					}
#					else{
#						carp "存在しないシート名(第2引数：$arg2)(" . $self->excelBookname() . ")。";
#					}
#					return ""
#				}
				#}
				#				#				$excelSheetmove->($self, $movesheet);
				#				#				return ''
				#				$flag = 'After';
				#				#$self->excelSheetmove($movesheet);
				#				$excelSheetmove->($self, $movesheet);
				#				$self->{childexcel} = $self->{excel}->ActiveWorkbook;
				#				return;
			}
			else{
				$movesheet = $self->excelSheetObject();	# アクティブシートを移動させる。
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
		$self->excelSheetmove($movesheet, $newsheet, $flag)
	}

	# 戻り値は、移動後のシートオブジェクトを返す(copyと違う)。
}

sub excelCellmemos() {
	# セルへのメモ(旧名称：コメント)追加用関数。
	#	第1引数：行指定。
	#	第2引数：列指定。
	#	第3引数：メモ値
	#	第4引数：書き込むシート名。
	#	第5引数：第4引数で指定したシート名が存在しない場合の対処(1を渡した場合でシートが存在しない場合、そのシートを作成後に書き込む)。
	#	todo: 普通に書き込む場合、太字になってしまう(要はバグ)。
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
	#my $sheet = $self->{activePage};

	unless( $row ) {
		# 引数が全くない場合、アクティブブックのアクティブシートのアクティブセルの値を取得する。
		my @retActiveCell = (
				$excel->ActiveCell->Row,	# 配列2つ目：行番号。
				$excel->ActiveCell->Column,	# 配列3つ目：列番号。
				$excel->ActiveCell->{Value},	# 配列4つ目：セル内容。
				$excel->ActiveCell->Address('False', 'False'),	# 配列5つ目：セル番地。
			);
		my $memos = eval{$excel->ActiveCell->Comment->{Text}};	# 配列1つ目：メモ内容。
		if( $memos ) {
			# コメントがある場合は、それを追加する。
			chomp $memos;
			unshift @retActiveCell, $memos;
		}
		else{
			# メモがない場合は、空文字列(undef)を格納する。
			unshift @retActiveCell, undef;
		}
			#say $sheet->ActiveCell->{Value};
			#$sheet->ActiveCell->Select;
			#$sheet->ActiveCell->{Select};
			#$book->ActiveCell->{Select};
			#$book->ActiveCell->Select;
			#say $book->ActiveCell;
			#say $sheet->{Name} . "シートがアクティブになっている。";
			#say $sheet->ActiveCell->{Value};
			#say $sheet->RangeSelection->Address;
			#say $book->RangeSelection->Address;
			#say $book->RangeSelection->{Address};
			#say $sheet->RangeSelection;
			#say $book->RangeSelection;
			#say $sheet->Cells(14, 3)->{Value};
			#say $sheet->CurrentRegion;
			#say $sheet->CurrentArray;
			#say $sheet->Region;
			#say $sheet->Cells;
			#say $sheet->Row;
			#say $sheet->Row1;
			#say $sheet->Formula2;
			#say $sheet->Formula;
			#say $sheet->Cells->{Address};
			#say $sheet->Cells->{Row};
			#say $sheet->Cells->{Column};
			#say $excel->ActiveCell->{Address} . "←ActiveCell->Address";
			#say $sheet->Cells->{CurrentRegion}->{Value};
			#say $sheet->Cells->{CurrentRegion};
			#my $currentRegion = $sheet->Cells->{CurrentRegion}->{Value};
			#my $currentRegion = $sheet->Cells->{CurrentRegion};
			#my $currentRegion = $sheet->Cells->{Worksheet};
			#my $currentRegion = $sheet->Range;
			#my $currentRegion = $sheet->UsedRange;
			#my $currentRegion = $sheet;
			#my $currentRegion = $sheet->Cells;
			#my $currentRegion = $book;
			#my $currentRegion = $book->ActiveSheet;
			#my $currentRegion = $book->ThisWorkbook;
			#my $currentRegion = $excel;
			#say %{$sheet->UsedRange};
			#my $currentRegion = $sheet->Cells->{Worksheet}->{Names};
			#my $currentRegion = $sheet->Cells->{Formula2};
			#say $sheet->Cells->{Formula2};
			#say $sheet->Cells->{Formula2Local};
			#say $sheet->Cells->{Formula2R1C1};
			#say %{$sheet->Cells->Cells->Cells->Cells->{Cells}};
			#my $currentRegion = $sheet->Cells->CurrentRegion->{Value};
			#my $currentRegion = $sheet->CurrentRegion->{Value};	エラー
			#my $cells = $sheet->Cells->{Value};
			#my $cells = $sheet->Cells;
			#while( my($index, $value) = each %{$currentRegion} ) {
			##while( my($index, $value) = each @{$currentRegion} ) {
			##while( my($index, $value) = each @{$cells} ) {
			#	#say "index($index)-->value($value)";
			#	#say "$index	-->	@$value";
			#	if( $value ) {
			#		say "$index               -->          $value";
			#	}
			#	else{
			#		say "$index               -->";
			#	}
			#}
			#say $sheet->Cells->Comment;
			#say %{$sheet->Cells};
			#say $sheet->Cells->{Address};	$1:$1048576
			#say $sheet->ActiveCells->{Address};	存在しない。
			#say $sheet->ActiveCell->{Address};	存在しない。
			#say $book->ActiveCells->{Address};	存在しない。
			#while( my($index, $value) = each %{$sheet->Cells} ) {
			#while( my($index, $value) = each $sheet->{Cells} ) {
			#while( my($index, $value) = each %{$sheet->{Cells}} ) {
			#	say "index($index)--->value($value)";
			#}
		return @retActiveCell if wantarray();
		return $memos if defined(wantarray());
	}

	if( ref $sheet eq 'ARRAY' ) {
		# ここで書き込み後に呼び出し元に戻る必要がある。
		#	否
		#	複数シートへの同時書き込みができない仕様だった。
#		my $cell = $self->excelSheetObject($sheet);
#
#		#my $commentExistence = eval{$book->ActiveSheet->Cells($row, $column)->Comment};
#		my $commentExistence = eval{$cell->Comment};
#		if( $commentExistence ){
#			$cell->ClearComments;
#		}
#		$cell->AddComment($cellWriteValue);
		foreach my $onesheet ( @$sheet ) {
			$activeSheetname = $self->excelCellmemos($row, $column, $cellWriteValue, $onesheet, $writeOrCreate);
		}

		return $activeSheetname;
	}
	elsif( $sheet =~ 'HASH' ) {
		# オブジェクト
		#	別オブジェクトの場合に対応できないため、調査せずに対応する。
		#my $workSheet = $book->Sheets($sheet->{Name});
		#if( $workSheet ) {
		#	# シートがあると判断する。
		#	$activeSheetname = $sheet->{Name};
		#}
		$activeSheetname = $self->excelSheetObject($sheet);
	}
	elsif( $sheet ) {
		# シート用の引数が設定された場合、探し出す。
		my @workSheet = in $book->Sheets();
		foreach my $value ( @workSheet ) {
			$activeSheetname = $value->Name;
			if( "$activeSheetname" eq "$sheet"){
				$activeSheetname = $value;
				last;	# break文。
			}
			else{
				undef $activeSheetname;
			}
		}
	}

	if( defined $cellWriteValue == undef ){
		# 書き込む値が指定されていない場合、対象セルのメモ値を取得する(アクティブシートが問答無用で対象になる)。
		my $commentExistence = eval{$book->ActiveSheet->Cells($row, $column)->Comment};
		if( $commentExistence ){
			my $memo = $book->ActiveSheet->Cells($row, $column)->Comment->{Text};
			chomp $memo;
			return $memo;
		}
		else{
			carp "メモが設定されていない(セル番地：row=>$row, column=>$column)。";
			return;
		}
	}
	elsif( defined $sheet == undef ){
		# アクティブシートの指定セルに値を書き込む。
		my $commentExistence = eval{$book->ActiveSheet->Cells($row, $column)->Comment};
		if( $commentExistence ){
			$book->ActiveSheet->Cells($row, $column)->ClearComments;
		}
		$book->ActiveSheet->Cells($row, $column)->AddComment($cellWriteValue);
	}
	elsif( $activeSheetname ){
		# 指定シートの指定セルに値を書き込む。
		$activeSheetname->Select;	# 複数シートが選択状態の場合書き込めないため、対象シートのみを選択する。
		#my $commentExistence = eval{$book->Sheets($activeSheetname->{Name})->Cells($row, $column)->Comment};
		my $commentExistence = eval{$activeSheetname->Cells($row, $column)->Comment};
		if( $commentExistence ){
			#$book->Sheets($activeSheetname->{Name})->Cells($row, $column)->ClearComments;
			$activeSheetname->Cells($row, $column)->ClearComments;
		}
		#$book->Sheets($activeSheetname->{Name})->Cells($row, $column)->AddComment($cellWriteValue);
		$activeSheetname->Cells($row, $column)->AddComment($cellWriteValue);
#say "ここに来ているよな？(シート名：$activeSheetname->{Name})(row:$row---col:$column)(値：$cellWriteValue)";
	}
	else{
		if( defined($writeOrCreate) == undef ) {
			# 指定シートがない場合、エラーにする(引数に何も渡されていない)。
			carp "指定シートが存在しない($sheet)。";
		}
		elsif( $writeOrCreate == 0 ) {
			# 引数に0を渡した場合は、アクティブシートを対象にする(指定シートがない場合に限るが)。
			my $commentExistence = eval{$book->ActiveSheet->Cells($row, $column)->Comment};
			if( $commentExistence ){
				$book->ActiveSheet->Cells($row, $column)->ClearComments;
			}
			$book->ActiveSheet->Cells($row, $column)->AddComment($cellWriteValue);
			$activeSheetname = $book->ActiveSheet;
#say "シートが存在しない(存在しないシート：$sheet)(シート名：$activeSheetname->{Name})(row:$row---col:$column)(値：$cellWriteValue)";
		}
		else{
			my $tmpSheetname = $book->ActiveSheet->{Name};	# 現在のアクティブシート名を保存。
			$book->Sheets->Add();	# シートの新規作成。

			my $commentExistence = eval{$book->ActiveSheet->Cells($row, $column)->Comment};
			if( $commentExistence ){
				$book->ActiveSheet->Cells($row, $column)->ClearComments;
			}
			$book->ActiveSheet->Cells($row, $column)->AddComment($cellWriteValue);

			$book->ActiveSheet->{Name} = "$sheet";	# シート名の変更。
			$activeSheetname = $book->ActiveSheet;
			$book->Sheets("$tmpSheetname")->Activate;	# 既存のアクティブシートに戻る。
		}
	}

	return $activeSheetname;
}

sub excelCells() {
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
	my @workSheet;

	if( $sheet ) {
		# シート用の引数が設定された場合、探し出す。
		@workSheet = $self->sheetsname();
		foreach my $value ( @workSheet ) {
			$activeSheetname = $value;
			if( "$activeSheetname" eq "$sheet"){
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
			return $book->Sheets("$activeSheetname");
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
		$book->Sheets("$activeSheetname")->Cells($row, $column)->{Value} = "$cellWriteValue";

		return $book->Sheets("$activeSheetname")->Cells($row, $column);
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
			$book->Sheets->Add();	# シートの新規作成。

			$book->ActiveSheet->Cells($row, $column)->{Value} = "$cellWriteValue";	# セルに値を書き込む。
			$book->ActiveSheet->{Name} = "$sheet";	# シート名の変更。
			$book->Sheets("$tmpSheetname")->Activate;	# 既存のアクティブシートに戻る。

			return $book->ActiveSheet->Cells($row, $column);
		}
	}
}


"以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
