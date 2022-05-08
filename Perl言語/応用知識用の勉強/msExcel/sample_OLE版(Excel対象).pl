# 同ディレクトリにあるExcelディレクトリ配下のmain.pmを読み込み、指定のExcelファイルを対象として書き込みを行う(もちろん読み込みも)。
package objectOrientedProgramming::main;
use v5.24;
use Encode;
use utf8;
use File::Spec::Functions;	# ディレクトリ操作。
#use Cwd;	ディレクトリ操作。

#use Win32::OLE qw(in with CP_UTF8);
#use Win32::OLE::Const 'Microsoft Excel';
#use strict;

our $VERSION = "0.002";
BEGIN { push @INC, "."; };

my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

binmode STDOUT, ':encoding(UTF-8)';
binmode STDIN,  ':encoding(UTF-8)';
binmode STDERR, ':encoding(UTF-8)';
#binmode STDERR, ':encoding(Shift-JIS)';

say "オブジェクト指向プログラミング-OLE版Excel読み書き(main)";

package main;
use Carp;
use Excel::main;

sub main() {
	my $utf8 = find_encoding('UTF-8');
	my $shiftJIS = find_encoding('Shift-JIS');

	my $object = Excel::main->new('excel');
	#my $object = Excel::main->new('word');
	#my $object = main->new();	Can't locate object method "new" via package "main" at XXXX.pl line 30.
	#	my $currentDir = Cwd::getcwd();
	#say $object->open('メモYYYYMMDD.xlsx');
	$object->open('メモYYYYMMDD.xlsx');
	#say $object->open('YYYYMMDD.xlsx');
	#say $object->open();
	#say $object->{filename};	メモYYYYMMDD.xlsx
	#$object->excelCells(5, 3, 'test');
	#$object->excelCells(5, 3, 'test', 'Sheet1', 1);	# 指定シートがない場合、そのシートを作成してから書き込む。
	#$object->excelCells(5, 3, 'test', 'Sheet1', 0);	# 指定シートがない場合、アクティブシートに書き込む。
	#$object->excelCells(5, 3, 'test', 'Sheet1');
	$object->excelCells(5, 3, 'test', '雛形');
	#$object->excelCells(5, 3, 'test', '雛形', 0);
	#$object->excelCells(5, 3, 'test', '雛形', 1);
	#$object->excelCells(5, 3, 'test', 'hogehoge');
	#$object->excelCells(5, 3, 'test', 'hogehoge', 1);
	#$object->excelCells(5, 3, 'test', 'テスト　test 朝来野智博', 1);	# 指定シートがない場合、そのシートを作成してから書き込む。
	#$object->excelCells(5, 3, 'test', 'a' x 50, 1);	# 指定シートがない場合、そのシートを作成してから書き込む。

	# Rangeメソッドを自前で構築するのはしんどいため、今後も関わることはないだろう。
	#	指定シートを戻り値としたメソッドにした。
	my $sheet = $object->excelRange( '雛形' );
	$sheet->Range("C3")->{'Value'} = 'テスト記入';
	$sheet->Range("C3")->Font->{'Bold'} = 'True';
	$sheet->Range("C3")->Font->{'Size'} = 16;

	$object->save('test');	# 引数に値を渡しているため、その名前を付けて保存(要は別名保存)。相対パスであること。

	say "以上。";
}
&main();

# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
