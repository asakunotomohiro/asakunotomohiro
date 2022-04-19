package perlStudyMicrosoftExcel;
$VERSION = "0.001";
use v5.24;
use Win32::OLE qw(in with);
use Win32::OLE::Const 'Microsoft Excel';
#use Path::Class qw( file dir);	←☆外部モジュールのようだ。
use File::Spec::Functions;
use Cwd;
use Encode;
use utf8;
use strict;

my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

say "外部モジュールを用いたマイクロソフト製品のエクセル操作。";

sub asakunoExcel() {
	my $workBook;
	my $currentDir = Cwd::getcwd();

	my $excel = Win32::OLE->new('Excel.Application', 'Quit') or die "cannot get active excel!";
	#Win32::OLE->Option(CP=>Win32::OLE::CP_UTF8, Warn=>3 );
	my $fileName = 'メモYYYYMMDD.xlsx';				# xlsxファイル名。
	#my $dirFilename = "$currentDir/dotfiles/$fileName";
	#my $dirFilename = "$currentDir/$fileName";
	#my ($volume, $directories, $file) = File::Spec->splitpath($dirFilename);
	#say "$volume, $directories, $file";
	#my $rootDir = File::Spec->rootdir();
	#say $rootDir;	# \
	#my $currentDir = File::Spec->curdir();
	#say $currentDir;	# .
	#say File::Spec->updir();	# ..
	#my $dirFilename = catdir(undef, $currentDir, $fileName);
	#my $workBook;
	#say File::Spec->rel2abs( $fileName );
	my $dirFilename = File::Spec->rel2abs( $fileName );

	say $dirFilename;
	#if( -f $dirFilename ){
	#if( -f encode('utf-8', decode('cp932', $dirFilename)) ){
	#if( -f Encode::encode('cp932', $dirFilename) ){
	if( -f encode('cp932', $dirFilename) ){
	#if( -f decode('cp932', $dirFilename) ){	# かろうじて動く。
	#if( -f decode('utf-8', $dirFilename) ){	# かろうじて動く。
	#if( -f encode('utf-8', $dirFilename) ){
	#if( -f "\Q$dirFilename" ){
	#if( -f "\Q$fileName" ){	←☆これでも見つけられないのはなぜだ？
	#if( -f $fileName ){
	#if( -f "D:\\Program\\メモYYYYMMDD.xlsx" ){
	#if( -e "\Q$dirFilename" ){
	#if( -f "D:\helix_test.hex" ){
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
	#if( -f "メモYYYYMMDD.xlsx" ){
	#if( -f "./メモYYYYMMDD.xlsx" ){
	#if( -f ".\メモYYYYMMDD.xlsx" ){
		$workBook = $excel->Workbooks->Open( encode('cp932', $dirFilename) );
	}
	else{
		say "ファイルを見つけられない($dirFilename)。";
		return 0;
	}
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
	my $sheet = $workBook->Worksheets(encode('cp932', "用語集"));
	#my $sheet = $workBook->Worksheets(encode('cp932', "abc"));
	#my $sheet = $workBook->Worksheets("雛形");
	#	$sheet->Range("A1")->{Value} = 'test';
	#	$sheet->SaveAs("test20220418");
	#	$workBook->Close();
	#	$excel->Quit();
	say encode('utf-8', decode('cp932', $sheet->Range("B1")->{Value}));	# 単語
	#say encode('utf-8', decode('cp932', $sheet->Range(1, 1)->{Value}));
	say encode('utf-8', decode('cp932', $sheet->Cells(1, 2)->{Value}));	# 単語
	#say $sheet->Cells(1, 2)->{Value};	# 文字化け。
	#say decode('utf-8', $sheet->Cells(1, 2)->{Value});	# 文字化け。
	say decode('cp932', $sheet->Cells(1, 2)->{Value});	# 単語
	$workBook->Close();
	$excel->Quit();
}
&asakunoExcel(@ARGV);


say "以上。"
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=perl noexpandtab:
