#package objectOrientedProgramming::main;
#$VERSION = "0.001";
use v5.24;
use utf8;
#失敗	use Path::Class qw(file dir);	# ディレクトリ操作。
use File::Spec::Functions qw(:ALL);	# ディレクトリ操作。

use strict;
use warnings;
#use Win32::OLE;
#	https://perldoc.jp/docs/modules/Win32-OLE-0.1502/Win32/OLE.pod#Module32Options
use Win32::OLE qw(in with CP_UTF8);	# 利用宣言(?)。
	Win32::OLE->Option(CP => CP_UTF8, Warn=>3);	# 利用実施(?)。
use Win32::OLE::Const 'Microsoft Excel';
use Encode;

# 以下、定数。
use constant CONST_SHIFTJIS => 'Shift-JIS';
use constant CONST_UTF8 => 'UTF-8';

sub main() {
	my $shiftJIS = find_encoding(CONST_SHIFTJIS);	# 定数利用が無駄になっている。
#失敗	binmode STDOUT, ':encoding(Shift-JIS)';
#	binmode STDOUT, ':encoding(UTF-8)';
	binmode STDOUT, ':encoding(' . CONST_UTF8 . ')';	# 定数利用が無駄になっている。

	# Excelオブジェクトを作成
	my $excel = Win32::OLE->new('Excel.Application', 'Quit') or die 'Excelオブジェクト作成失敗：$!';
	$excel->{'DisplayAlerts'} = 0;	# 上書き保存時の警告無効化。

	# Excelファイルを開く。
	my $currentDir = Cwd::getcwd();	# カレントディレクトリ
	my $volume = 'c:';
	my $pathfile = '\Users\asakunotomohiro\Desktop\memo.xlsx';	# 不要。
	my $path = '\Users\asakunotomohiro\Desktop';
	my $fileName = 'memo.xlsx';	# xlsxファイル名。
#失敗	my $dirFilename = File::Spec->rel2abs( $fileName );	# 相対パスを絶対パスに変換。
	my $dirFilename = catpath($volume, $path, $fileName);
#失敗	my $readfile = $pathfile->open or die "ファイルオープン失敗$!";
#失敗	my $workbook = $excel->Workbooks->Open($readfile) or die 'Excelファイルオープン失敗：$!';;
#	say 'rootDir--->', catdir(rootdir(), qw(strawberry perl bin));
#	my $workbook = $excel->Workbooks->Open($pathfile) or die 'Excelファイルオープン失敗：$!';
	my $workbook = $excel->Workbooks->Open($dirFilename) or die 'Excelファイルオープン失敗：$!';

	# ワークシートを選択。
	my $worksheet = $workbook->Worksheets(1);

	# セルに値を書き込む。
	#★★★Shift_JIS★★★	$worksheet->Cells(1, 1)->{Value} = encode('Shift_JIS', 'こんにちは世界');
	#say decode($shiftJIS, $worksheet->Cells(1, 1)->{Value});
	$worksheet->Cells(1, 1)->{Value} = 'こんにちは世界';
	say $worksheet->Cells(1, 1)->{Value};

	# 保存
	my $fileTmpName = 'memoTmp.xlsx';	# xlsxファイル名。
	my $dirFileTmpname = catpath($volume, $path, $fileTmpName);
	unlink $dirFileTmpname;
	$workbook->SaveAs($dirFileTmpname);

	# 終了。
	$excel->Quit();
}
&main();

say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
