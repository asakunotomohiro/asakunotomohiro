package perlStudyMicrosoftExcel;
use v5.24;
use Win32::OLE qw(in with CP_UTF8);
use Win32::OLE::Const 'Microsoft Excel';
#use Path::Class qw( file dir);	←☆外部モジュールのようだ。
use File::Spec::Functions;
use Cwd;
use Encode;
#use Encoding::FixLatin qw(fix_latin);
#use utf8;
use strict;
our $VERSION = "0.001";

my $asakuno = "朝来野智博";
my @asakuno = qw( 朝来野 智博 朝来野智博 );

#binmode STDOUT, ':encoding(UTF-8)';
#binmode STDOUT, ':encoding(Shift-JIS)';

#say encode('utf-8', "外部モジュールを用いたマイクロソフト製品のエクセル操作。");
say "外部モジュールを用いたマイクロソフト製品のエクセル操作。";

sub asakunoExcel() {
	my $workBook;
	my $currentDir = Cwd::getcwd();
	say "CP->" . Win32::OLE->Option('CP');	# 空文字列(undef)	←☆そんなわけあるかい。
	#Win32::OLE->Option(CP=>CP_UTF8, Warn=>3 );	#	←☆これが必須になったが、これは何をしている？
	#say "CP->" . Win32::OLE->Option('CP');	# 65001

	my $excel = Win32::OLE->new('Excel.Application', 'Quit') or die "cannot get active excel!";
	my $fileName = 'メモYYYYMMDD.xlsx';				# xlsxファイル名。
	my $dirFilename = File::Spec->rel2abs( $fileName );
	#my $dirFilename = encode('Shift-JIS', File::Spec->rel2abs( $fileName ));
	#my $dirFilename = decode('Shift-JIS', File::Spec->rel2abs( $fileName ));	大きく間違ったようだ。

	#say encode('utf-8', "$dirFilename");
	say "$dirFilename";
	#say "$dirFilename";
	say "-" x 30;
	#if( -f Encode::encode('Shift-JIS', $dirFilename) ){
	#if( -f encode('UTF-8', $dirFilename) ){
	#if( -f decode('UTF-8', $dirFilename) ){
	if( -f $dirFilename ){
		$workBook = $excel->Workbooks->Open( $dirFilename );
	}
	else{
		say "ファイルを見つけられない($dirFilename)。";
		return 0;
	}
	my $sheet = $workBook->Worksheets("用語集");
	say $sheet->Cells(1, 2)->{Value};	# 単語
	#say encode('Shift-JIS', $sheet->Cells(1, 2)->{Value});
	$workBook->Close();
	$excel->Quit();
}
&asakunoExcel(@ARGV);


say "以上。"
#	今までのプログラムと異なるのは、ファイルの文字コードを変えたこと。
#												↓
# vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=Shift-JIS ft=perl noexpandtab:
