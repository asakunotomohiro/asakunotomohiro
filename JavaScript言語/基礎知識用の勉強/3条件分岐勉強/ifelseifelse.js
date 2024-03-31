"use strict";


// ダイアログ出力。
console.log("基礎知識5種類の勉強のうち、条件分岐。");

/*
 * 以下、配列宣言。
 */
const asakuno = [ 20220217, 20220218, 'asakuno', ];

/*
 * 以下、条件分岐。
 */
if( 20220217 == asakuno[0] ) {
	console.log("if文内容：" + asakuno[0]);
}
// 出力結果。
//			if文内容：20220217

if( 20220218 == asakuno[0] ) {
	console.log("if文内容：" + asakuno[0]);
}
else if( 20220218 == asakuno[1] ) {
	console.log("elseif文内容：" + asakuno[1]);
}
// 出力結果。
//			elseif文内容：20220218

if( 20220218 == asakuno[0] ) {
	console.log("if文内容：" + asakuno[0]);
}
else if( 20220219 == asakuno[1] ) {
	console.log("elseif文内容：" + asakuno[1]);
}
else{
	console.log("else文内容：" + asakuno[2]);
}
// 出力結果。
//			else文内容：asakuno


console.log("------------------");
// boolean型
if( true ) {
	console.log("true出力");
}
else if( false ) {
	console.log("false出力");
}
else{
	console.log("else");
}
// 出力結果。
//			true出力

if( 0 ) {
	console.log("true出力");
}
else if( false ) {
	console.log("false出力");
}
else{
	console.log("else");
}
// 出力結果。
//			else

if( 1 ) {
	console.log("true出力");
}
else if( false ) {
	console.log("false出力");
}
else{
	console.log("else");
}
// 出力結果。
//			true出力

if( '出力テスト' ) {
	console.log("文字出力");
}
else if( true ) {
	console.log("true出力");
}
else{
	console.log("else");
}
// 出力結果。
//			文字出力

console.log('----------------------------------');

const asakunoTrim = '  2space 3space   ';
console.log( asakunoTrim );	//   2space 3space   
console.log( asakunoTrim.trim() );	// 2space 3space	←☆完全に前後のスペースが削除されている。

const asakunoNonData = null;
/*
 *	以下の処理を置き換えることができる。
 *		if( asakunoNonData !== null && asakunoNonData !== undefined ) {
 *			console.log(asakunoNonData);
 *		}
 *
 */
if( asakunoNonData?.length == null ) {
	console.log('Nullである。');	//	←☆出力された。
}
if( asakunoNonData?.length == '' ) {
	console.log('Nullである。');	//	←☆出力されない。
}
if( asakunoNonData?.length == undefined ) {
	console.log('Nullである。');	//	←☆出力された。
}
if( asakunoNonData?.length == 0 ) {
	console.log('Nullである。');	//	←☆出力されない。
}
console.log(asakunoNonData?.length());	// undefined	←☆上記の置き換え前の3行がこれ1行で済むようになった。
console.log(asakunoNonData?.trim() + '←トリム処理。');	// undefined←トリム処理。
//console.log(asakunoNonData.trim() + '←トリム処理。');	Uncaught TypeError: asakunoNonData is null

console.log('----------------------------------');




console.log('----------------------------------');


/* vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=javascript noexpandtab: */
