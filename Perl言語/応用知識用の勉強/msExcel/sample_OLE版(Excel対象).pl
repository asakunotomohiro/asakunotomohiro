# 同ディレクトリにあるExcelディレクトリ配下のmain.pmを読み込み、指定のExcelファイルを対象として書き込みを行う(もちろん読み込みも)。
#	Shift-JISを使うため、ファイル名やPathなどにユニコード文字は使えない・・・だろう。
#package objectOrientedProgramming::main;
use v5.24;
use Encode;
use utf8;
use File::Spec::Functions;	# ディレクトリ操作。

our $VERSION = "0.002";
BEGIN { push @INC, "."; };

my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

binmode STDOUT, ':encoding(UTF-8)';
binmode STDIN,  ':encoding(UTF-8)';
binmode STDERR, ':encoding(UTF-8)';

say "オブジェクト指向プログラミング-OLE版Excel読み書き(main)";

package main;
use Carp;
use Excel::main;

sub main() {
	my $utf8 = find_encoding('UTF-8');
	my $shiftJIS = find_encoding('Shift-JIS');

	my $object = Excel::main->new('excel');
	#my $book = $object->new('hoge.xlsx');
	#my $book = $object->new('');
	#my $book = $object->new();
	my $book = $object->open('C:\Users\asakunotomohiro\Desktop\memo.xlsx');
	#my $book = $object->new('C:\Users\asakunotomohiro\Desktop\memo.xlsx');
	my $book = $object->open('abc.xlsx');
	#$object->close();
	#$object->save('別名保存1');
	#my $book = $object->open('hoge.xlsx');
	#my $book = $object->open('abc.xlsx');
	#$object->save('別名保存2');
	#my $book = $object->new('abc.xlsx');
	#my $book = $object->new();
	#my $book = $object->open('メモYYYYMMDD.xlsx');
	#my $book = $object->open();
	#my @books = $object->excelBooksname();
	#say "ブック一覧：@books";
	#$object->close('', 'Book1');
	#$object->close('', 'memo1');
	#$object->close('', 'メモYYYYMMDD.xlsx');
	#$object->close();
	#$object->quit();
	#$object->excelBackup('バックアップ.xlsx');
	#$object->excelBackup('バックアップ');
	#$object->excelBackup();
	#$object->excelBackup('../バックアップ');
	#$object->excelBackup('../バックアップ.xlsx');
	#$object->excelBackup('../');
	#$object->excelBackup('C:\Perl64');
	#$object->excelBackup('C:\Perl64444');
	#$object->excelBackup('C:\Perl6444\eg\cgi');
	#$object->excelBackup('C:\Perl64\バックアップ');
#	say "シート名：" . $object->excelSheetname;
#	say "ブック名：" . $object->excelBookname;
#	say "セルの合計値：" . $object->excelRangeFormulafuncinsert('A1:A3', 'A4');
#	$object->selectsheet('SheetE');
	my $sheet = $object->excelSheetObject();
#	#$object->save();	無駄。
#	my $book = $object->open('3sheets.xlsx');
#	#say "Bookのブック名：" . $book->{Name};
#	#say "Bookのシート名：" . $book->ActiveSheet->{Name};
#	my $sheetname = $sheet->{Name};
#	my @books = $object->excelBooksname();
#	say "シート移動前のブック一覧：@books";
#	my $book = $object->excelSheetmove( $sheet );
#	#$object->excelSheetmove( $sheet );
#	say "${sheetname}を別ブックに移動したつもり";
#	say "現在のブック名：" . $object->excelBookname;
#	say "現在のシート名：" . $object->excelSheetname;
#	my @books = $object->excelBooksname();
#	say "シート移動後のブック一覧：@books";
#	$book->save();
#	say "Bookオブジェクト名：" . $book;
#	say "Bookのブック名：" . $book->{Name};
#	say "Bookのシート名：" . $book->ActiveSheet->{Name};
#	$object->save($sheetname);
#	return;

	#my @info = $object->excelInfo();
	#say "詳細：@info";

	my @books = $object->excelBooksname();
	say "ブック一覧：@books";
	#say "ブック一覧：$books[0]->{Name}";
	my @sheets = $object->excelSheetsname();
	say "シート一覧：@sheets";
	@sheets = $object->excelSheetsname('memo.xlsx');
	#@sheets = $object->excelSheetsname('hogehogeho');
	#@sheets = $object->excelSheetsname(1);
	#@sheets = $object->excelSheetsname(0);
	say "シート一覧：@sheets";

	#$object->save('D:\\Program\ Files\\別名保存');
	#$object->save('D:\Program Files\別名保存');
	#$object->save('D:\Program Files\別名保存.xlsx');
	#$object->save('D:\\Program\ Files\\別名保存.xlsx');
	#$object->save('', 'memo.xlsx');
	#$object->save('', {FileName=>'C:\Perl64\別名保存.xlsx', Password=>'asakuno'});
	#$object->save('', {FileName=>'C:\Perl64\別名保存', Password=>'asakuno'});
	#$object->save('', {FileName=>'test', Password=>'asakuno'});
	#$object->save('別名保存ver2', {Password=>'asakuno'});
	#$object->save('C:\Perl64\別名保存');
	#$object->save('C:\Perl64\AbCd', {Password=>'asakuno'});
	say "シート名：" . $object->excelSheetname;
	#$object->selectsheet('5 W 1 H');
	$object->excelSheetAdd(3);
	#$object->selectsheet('5 W 1 H');
	$object->selectsheet('6 W 2 H');
	#$object->selectsheet(4);
	#$object->selectsheet();
	#$object->selectsheet('hogehogehoge');
	#$object->selectsheet(100);
	say "シート名：" . $object->excelSheetname;
	#$object->selectsheet('SheetE');
	#$object->selectsheet('雛形');
	#say "シート名：" . $object->excelSheetname;
	#$object->excelSheetdelete();
	#$object->excelSheetdelete('雛形');
	#$object->excelSheetdelete('abcdefほげほげ');
	#my $book = $object->excelSheetmove( $sheet );
	#my $delafter = $object->excelSheetdelete('SheetE');
	#my $delafter = $object->excelSheetdelete('Sheet3');
	#my $delafter = $object->excelSheetdelete('hogehoge');
	#my $delafter = $object->excelSheetdelete(['用語集', 'hogeほげ', 'Sheet3', '5 W 1 H']);
	#my $delafter = $object->excelSheetdelete();
	#my @delsheets = ('用語集', 'hogeほげ', 'Sheet3', '5 W 1 H');
	#my $delafter = $object->excelSheetdelete( \@delsheets );
	#say "削除後のアクティブシート：$delafter->{Name}";
	$object->selectsheet('5 W 1 H');
	say "シート名：" . $object->excelSheetname;
	$object->excelCells(8, 4, '書き込み20220709');
	#my $book = $object->excelBookObject();
	#my ($row, $col) = $object->excelCellmemos();
	#say "row(${row}行):col(${col}列)";
	$object->selectsheet('用語集');
	my ($memos) = $object->excelCellmemos();
	say "メモ：$memos";
	my $cell = $object->excelSheetObject(['SheetB', 'Sheet2', '雛形', 'hogehogehoge']);
	#my $sheets = $object->excelSheetObject(['SheetB', 'Sheet2', '雛形', ]);
	#my ($row, $col) = $sheets->Activate;
		#$sheets->Cells(8, 4)->{Value} ='書き込み20220709';
		#$sheets->ActiveSheet->Cells(8, 4)->{Value} ='書き込み20220709';
		#$sheets->ActiveCell->{Value} ='書き込み20220709';
		#$sheets->{Value} ='書き込み20220709';
		$cell->{Value} ='書き込み20220709';	# 書き込み成功した。
		#$cell->Range("B3")->{Value} ='書き込み20220709';	# 失敗したが、アクティブシート1枚への書き込みには成功した。
		$cell->Offset(9, 7)->{Value} ='書き込み20220710';	# 失敗したが、アクティブシート1枚への書き込みには成功した。
	#my $cell = $object->excelCellmemos(10, 8, '複数シートに一斉書き込みテスト', ['SheetB', 'Sheet2', '雛形' ]);
	#my $cell = $object->excelCellmemos(10, 8, '複数シートに一斉書き込みテスト', 'SheetB');
	#my $cell = $object->excelCellmemos(10, 8, '複数シートに一斉書き込みテスト', ['SheetB', 'Sheet2', '雛形', 'hogehogehoge']);
	#my $cell = $object->excelCellmemos(10, 8, '複数シートに一斉書き込みテスト', ['SheetB', 'Sheet2', '雛形', 'hogehogehoge'], 1);
	#say "メモへの書き込みシート名：$cell->{Name}";
	$object->save('別名保存');
	#$object->excelSheetmove();
	#$object->excelSheetmove('SheetB');
	#$object->excelSheetmove('Sheet3');
	#say "移動シート名：$sheet->{Name}";
	#$object->excelSheetmove( $sheet );
	#$object->excelSheetmove(['用語集', '雛形', 'hogehoge', 'SheetA'], 'SheetB');
	#$object->excelSheetmove(['用語集', '雛形', 'hogehoge', 'SheetA'], 'SheetB', 'hoge');
	#$object->excelSheetmove(['用語集', 'hogehoge', 'SheetA', '雛形'], 'SheetB', 'after');
	#$object->excelSheetmove(['hogehoge', 'SheetA', '雛形', '用語集'], 'SheetB', 'before');
	#$object->excelSheetmove(['hogehoge', 'SheetA', '雛形', '用語集'], 'SheetE', 'before');
	#$object->excelSheetmove(['hogehoge', 'SheetA', '雛形', '用語集'], 'hoge', 'before');
	#$object->excelSheetmove(['hogehoge', 'SheetA', '雛形', '用語集'], $sheet, 'before');
	#$object->excelSheetmove(['用語集', '雛形', 'hogehoge', 'SheetA'] );
	#$object->excelSheetmove(['用語集', '雛形', 'hogehoge', 'SheetA'], 'hoge' );
	#say "[$sheet->{Name}]シートに移動する。";
	#$object->excelSheetmove(['用語集', '雛形', 'hogehoge', 'SheetA'], $sheet );
	#$object->excelSheetmove(['用語集', '雛形', 'hogehoge', 'SheetA'], 'before' );
	#$object->excelSheetmove(['用語集', '雛形', 'SheetA'] );
	#$object->save('1シートのみ移動済み');
	#$book->save();	# 自作関数ではなく、本物のセーブ関数を呼んでいるようだ。
	#$object->save('../別名保存');
	#$object->save('別名保存.xxx');
	#$object->save('C:\rakudo123\別名保存');
	#$object->save('C:\rakudo\別名保存');
	#$object->selectbook('memo.xlsx');
	#say "ブック名：" . $object->excelBookname;
	#say "シート名：" . $object->excelSheetname;
	#$object->selectbook('memo');
	#say "ブック名：" . $object->excelBookname;
	#say "シート名：" . $object->excelSheetname;
	#$object->selectbook(0);
	#say "ブック名：" . $object->excelBookname;
	#say "シート名：" . $object->excelSheetname;
	#$object->selectbook();
	#say "ブック名：" . $object->excelBookname;
	#say "シート名：" . $object->excelSheetname;
	#$object->selectbook(100);
	#say "ブック名：" . $object->excelBookname;
	#say "シート名：" . $object->excelSheetname;
	#my $info = $object->excelInfo();
	#say "ブック情報：$info";
	#my @info = $object->excelInfo();
	#say "詳細情報：@info";
	#say "Perlプログラム：" . $object->perlProgram();

	#my $sheet = $object->excelRange();
	#say "range：$sheet->{Name}";
	#my $sheet = $object->excelRange('雛形');
	#say "range：$sheet->{Name}";
	#my $sheet = $object->excelRange('あああhogeいいい');
	#say "range：$sheet->{Name}";

	#my $book = $object->activeBook();
	#say "アクティブブック名：$book->{Name}";
	#my $sheet = $object->activeSheet();
	#say "アクティブシート名：$sheet->{Name}";
#	$book = $object->open('3sheets.xlsx');
#	@books = $object->excelBooksname();
#	say "ブック一覧：@books";
#	@sheets = $object->excelSheetsname();
#	#pop @sheets;
#	say "シート一覧：@sheets";
#	$book = $object->excelSheetmove( \@sheets );
#	#$object->excelSheetmove( $sheets[2] );
#	#say "移動したいシート名：$sheets[2]";
#	$object->save('新規Excelブックに移動');
#	$book->save();
#	@books = $object->excelBooksname();
#	say "ブック一覧：@books";
#	@sheets = $object->excelSheetsname();
#	say "シート一覧：@sheets";
#	say "ブック名：" . $object->excelBookname();
	#$object->close();
	#@books = $object->excelBooksname();
	#say "ブック一覧：@books";

}
&main();

say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
