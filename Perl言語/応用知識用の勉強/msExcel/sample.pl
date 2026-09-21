package sample;
#package perlStudyMicrosoftExcel;
use v5.24;
use Win32::OLE qw(in with CP_UTF8);
use Win32::OLE::Const 'Microsoft Excel';
#use Path::Class qw( file dir);	←☆外部モジュールのようだ。
use File::Spec::Functions;
use Cwd;
use Encode;
#use Encoding::FixLatin qw(fix_latin);
use utf8;
use strict;
our $VERSION = "0.001";

my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

#binmode STDOUT, ':utf8';	I/O layer ":utf8" used (Use ":encoding(UTF-8)" to get strict validation)
binmode STDOUT, ':encoding(UTF-8)';
#binmode STDIN, ':encoding(Shift-JIS)';	きっと無関係。
#binmode STDOUT, ':encoding(Shift-JIS)';	完全な文字化け。

#say encode('utf-8', "外部モジュールを用いたマイクロソフト製品のエクセル操作。");
say "外部モジュールを用いたマイクロソフト製品のエクセル操作。";

sub asakunoExcel() {
	my $workBook;
	my $currentDir = Cwd::getcwd();
	say "CP->" . Win32::OLE->Option('CP');	# 空文字列(undef)	←☆そんなわけあるかい。

	my $excel = Win32::OLE->new('Excel.Application', 'Quit') or die "cannot get active excel!";
	#Win32::OLE->Option(CP=>Win32::OLE->CP_UTF8, Warn=>3 );
	Win32::OLE->Option(CP=>CP_UTF8, Warn=>3);	#	←☆これが必須になったが、これは何をしている？
	my $fileName = 'メモYYYYMMDD.xlsx';				# xlsxファイル名。
	#my $dirFilename = "$currentDir/dotfiles/$fileName";
	#my $dirFilename = "$currentDir/$fileName";
	#my ($volume, $directories, $file) = File::Spec->splitpath($dirFilename);
	#say "$volume, $directories, $file";	# C:, /Users/asakunotomohiro/Desktop/, メモYYYYMMDD.xlsx
	#my $rootDir = File::Spec->rootdir();
	#say $rootDir;	# \
	#my $currentDir = File::Spec->curdir();
	#say $currentDir;	# .
	#say File::Spec->updir();	# ..
	#my $dirFilename = catdir(undef, $currentDir, $fileName);
	#my $workBook;
	#say File::Spec->rel2abs( $fileName );	# C:\Users\asakunotomohiro\Desktop\メモYYYYMMDD.xlsx
	my $dirFilename = File::Spec->rel2abs( $fileName );

	#say encode('utf-8', "$dirFilename");
	say "$dirFilename";
	#say "$dirFilename";
	say "-" x 30;
	if( -f encode('Shift-JIS', $dirFilename) ){
	#if( -f $dirFilename ){
	#if( -f encode('utf-8', decode('cp932', $dirFilename)) ){
	#if( -f Encode::encode('cp932', $dirFilename) ){
	#if( -f encode('cp932', $dirFilename) ){	# 動くように見える。	←☆不可。
	#if( -f Encode::decode('Shift-JIS', $dirFilename) ){	# 動かない。
	#if( -f decode('Shift-JIS', $dirFilename) ){	# 動かない。
	#if( -f Encode::encode('Shift-JIS', $dirFilename) ){	# 動かない。
	#if( -f decode('Shift-JIS', $dirFilename) ){	# 動かない。
	#if( -f Encode::encode('utf-8', $dirFilename) ){	# 動かない。
	#if( -f decode('utf-8', $dirFilename) ){	# 動かない。
	#if( -f Encode::decode('utf-8', Encode::decode('Shift-JIS', $dirFilename)) ){	# かろうじて動く。	←☆動く？
	#if( -f decode('utf-8', decode('Shift-JIS', $dirFilename)) ){	# かろうじて動く。	←☆動く？
	#if( -f decode('Shift-JIS', decode('utf-8', $dirFilename)) ){	# かろうじて動く。	←☆動く？
	#if( -f decode('Shift-JIS', $dirFilename) ){	# かろうじて動く(ワイドキャラクタ警告が複数出る)。
	#if( -f decode('cp932', $dirFilename) ){	# かろうじて動く。
	#if( -f decode('utf-8', $dirFilename) ){	# かろうじて動く。
	#my $test fix_latin($dirFilename);
	#if( -f decode('utf-8', $test) ){
	#if( -f encode('utf-8', $dirFilename) ){
	#if( -f decode('Shift-JIS', $dirFilename) ){
	#if( -f "\Q$dirFilename" ){
	#if( -f "\Q$fileName" ){	←☆これでも見つけられないのはなぜだ？
	#if( -f $fileName ){
	#if( -f "D:\\Program\\メモYYYYMMDD.xlsx" ){
	#if( -e "\Q$dirFilename" ){
	#if( -f "D:\helix_rev2_led_test.hex" ){
	#if( -f "\QD:/go mi/test.txt" ){
	#if( -f "D:/go\ mi/test.txt" ){
	#if( -f quotemeta('"D:/go mi/test.txt"') ){
	#if( -f quotemeta("D:/go mi/test.txt") ){
	#if( -f quotemeta("'D:/go mi/test.txt'") ){
	#if( -f quotemeta("'D:/go\ mi/test.txt'") ){
	#if( -f quotemeta("'D:/go mi/test.txt'") ){
	#if( -f '\"D:/go\ mi/test.txt\"' ){
	#if( -f "\'D:/go\ mi/test.txt\'" ){
	#if( -f "\'D:/go mi/test.txt\'" ){
	#$dirFilename = $dirFilename =~ s/ /\\ /gr;
	#$dirFilename =~ s/ /\\ /gr;	←☆失敗。
	#say $dirFilename;
	#if( -f "$dirFilename" ){
	#if( -f "C:/Users/asakunotomohiro/Desktop/メモYYYYMMDD.xlsx" ){
	#if( -f "メモYYYYMMDD.xlsx" ){
	#if( -f "./メモYYYYMMDD.xlsx" ){
	#if( -f ".\メモYYYYMMDD.xlsx" ){
		#say "if文：$dirFilename";
		#$workBook = $excel->Workbooks->Open( encode('cp932', $dirFilename) );
		#$workBook = $excel->Workbooks->Open( encode('Shift-JIS', $dirFilename) );
		#$workBook = $excel->Workbooks->Open( decode('Shift-JIS', $dirFilename) );
		#$workBook = $excel->Workbooks->Open( encode('Shift_JIS', $dirFilename) );
		$workBook = $excel->Workbooks->Open( $dirFilename );
		#$workBook = $excel->Workbooks->Open( encode('utf-8', $dirFilename) );
		#$workBook = $excel->Workbooks->Open( decode('utf-8', $dirFilename) );
	}
	else{
		say "ファイルを見つけられない($dirFilename)。";
		return 0;
	}
	#say "if文後";
	#my $workBook = $excel->Workbooks->Open("C:\\Users\\asakunotomohiro\\Desktop\\メモYYYYMMDD.xls");
	#my $workBook = $excel->Workbooks->Add;
	#my $workBook = $excel->Workbooks->Open("test20220418.xlsx");	←☆動いた。
	#my @sheet = $workBook->Sheets;	Can't call method "Sheets" on an undefined value at XXXX.pl line 21.
	#my @sheet = $workBook->Workbooks->Sheets;	Can't call method "Workbooks" on an undefined value at XXXX.pl line 22.
	#my @sheets = $excel->Sheets;
	#foreach my $sheet ( @sheets ) {
	#	say $sheet;	空文字列(undef)
	#}
	#my $sheet = $workBook->ActiveSheet;
	#my $sheet = $workBook->Worksheets("def");
	#my $sheet = $workBook->Worksheets(encode('cp932', "用語集"));
	#my $sheet = $workBook->Worksheets(decode('Shift-JIS', "用語集"));
	my $sheet = $workBook->Worksheets("用語集");
	#my $sheet = $workBook->Worksheets(decode('cp932', "用語集"));
	#my $sheet = $workBook->Worksheets(encode('cp932', "abc"));
	#my $sheet = $workBook->Worksheets("雛形");
	#	$sheet->Range("A1")->{Value} = 'test';
	#	$sheet->SaveAs("test20220418");
	#	$workBook->Close();
	#	$excel->Quit();
	#say encode('utf-8', decode('cp932', $sheet->Range("B1")->{Value}));	# 単語
	#say encode('utf-8', decode('Shift-JIS', $sheet->Range("B1")->{Value}));	# 単語
	say $sheet->Cells(1, 2)->{Value};	# 単語	←☆ワイドキャラクタ
	#say decode('Shift-JIS', $sheet->Range("B1")->{Value});	# 単語
	#say decode('utf-8', $sheet->Range("B1")->{Value});
	#	軒並み文字化け(binmode設定が原因)。	say encode('utf-8', $sheet->Range("B1")->{Value});	# 単語
	#	軒並み文字化け(binmode設定が原因)。	say encode('Shift-JIS', $sheet->Range("B1")->{Value});	# 文字化け。
	#	軒並み文字化け(binmode設定が原因)。	say encode('utf-8', encode('Shift-JIS', $sheet->Range("B1")->{Value}));	# 文字化け。
	#say decode('utf-8', encode('Shift-JIS', $sheet->Range("B1")->{Value}));	# 単語
	#say encode('utf-8', decode('cp932', $sheet->Range(1, 1)->{Value}));
	#say encode('utf-8', decode('cp932', $sheet->Cells(1, 2)->{Value}));	# 単語
	#say encode('utf-8', decode('Shift-JIS', $sheet->Cells(1, 2)->{Value}));	# 単語
	#say decode('Shift-JIS', $sheet->Cells(1, 2)->{Value});	# 単語
	#say $sheet->Cells(1, 2)->{Value};	# 文字化け。
	#say decode('utf-8', $sheet->Cells(1, 2)->{Value});	# 文字化け。
	#say decode('cp932', $sheet->Cells(1, 2)->{Value});	# 単語	←☆ワイドキャラクタ
	#say decode('Shift-JIS', $sheet->Cells(1, 2)->{Value});	# 単語	←☆ワイドキャラクタ
	$workBook->Close();
	$excel->Quit();
}

sub getExcelCellDATA() {
	# 指定のセルデータを読み込み、表示する。
	my $sheet = shift;

	say "Sheet name : " . Encode::encode('utf-8', $sheet->get_name());	# Sheet name : 5W1H	←☆シート名

	my $cell = $sheet->get_cell(1, 2);
	say Encode::encode('utf-8', $cell->value());	# 意味イミ
}
&asakunoExcel(@ARGV);


#say encode('utf-8', "以上。")
say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
