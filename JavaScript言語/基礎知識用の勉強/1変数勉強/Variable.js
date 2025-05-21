"use strict";
// test = "テスト代入";	←☆1行目の宣言があるため、letもしくは、varを付けずに変数を用いた場合にエラーになる。


// ダイアログ出力。
console.log("基礎知識5種類の勉強のうち、変数。");

/*
 * 以下、リテラル。
 */
// 以下、文字列リテラル。
console.log("123");
// 以下、整数リテラル。
console.log(456);
// 以下、小数リテラル。
console.log(789.1);

/*
 * 以下、エスケープシーケンス。
 */
console.log("ハローワールドからの\"こんにちは世界。\"");
console.log('ハローワールドからの"こんにちは世界。"');
console.log('ハローワールド。\nそして、\rこんにちは世界。');
// 他のエスケープシーケンス
//		\'
//		\"
//		\\
//		\t
//		\n	←☆Unix系のLF。
//		\r	←☆これは、いつ使う？どう使う？	WindowsのCRLF。

// 以下、テンプレート文字列のひとつ？
console.log(`ハローワールド。
そして、
こんにちは世界。`);

// 以下、テンプレート文字列(バッククォート記号で括る)。
let name = "朝来野智博";
let str  = `私は
${name}
という？`;
console.log(str);

// 以下、定数。
const ASAKUNO = "asakuno";
console.log(ASAKUNO);
// console.log(asakuno);	←☆エラーになる(小文字の変数が無いため)。
// ASAKUNO = "tomohiro";	←☆エラーになる(定数への代入をしたため)。

/*
 * 算術演算
 */
// 足し算
let sum1 = 20211128 + 1;
let sum2 = 20211129 + 2;
console.log(sum1);	// 20211129
console.log(sum2);	// 20211131
sum1 = 6;
sum2 = 5;
let add = sum1 + sum2;
console.log(add);	// 11
// 引き算
let sub = sum1 - sum2;
console.log(sub);	// 1
// 掛け算
let mul = sum1 * sum2;
console.log(mul);	// 30
// 引き算
let div = sum1 / sum2;
console.log(div);	// 1.2
// 余り
sum1 = 111;
sum2 = 10;
let par = sum1 % sum2;
console.log(par);	// 1
// 累乗
sum1 = 2;
sum2 = 3;
let rui = sum1 ** sum2;
console.log(rui);	// 8
rui = sum2 ** sum1;
console.log(rui);	// 9

/*
 * 文字列結合
 */
let str1 = "朝来野";
let str2 = "智博";
str = str1 + str2;
console.log(str);	// 朝来野智博
str1 = "1";
str2 = 2;
str = str1 + str2;
console.log(str);	// 12	←☆文字列のため、3ではなく、1と2が結合される(算術ではない)。
str1 = "1";
str2 = 2;
let sum = 3;
str = str1 + str2 + sum;
console.log(str);	// 123	←☆文字列のため、3ではなく、1と2が結合される(算術ではない)。
str = str1 + (str2 + sum);
console.log(str);	// 15	←☆括弧を付けて優先順位を変えたことで、算術が行われた後に結合された。

const concatValue = str.concat('+記号の代わりに文字列結合');
console.log(concatValue);	// 15+記号の代わりに文字列結合

str = '>---'.repeat(3);
console.log(str);	// >--->--->---	←☆指定回数分繰り返す。

/*
 * 多バイトの文字数出力
 */
const str3 = '朝来野';
console.log(str3.length);	// 3
console.log([...str3].length);	// 3	←☆どちらも同じ結果だが、こっちを使うのが吉らしい(私が見ているのは古い情報か？)。

/*
 * 文字埋め(C言語で言う変換指定子)。
 */
const str4 = 'asakuno';
console.log(str3.padStart(5, 'x'));		// xx朝来野	←☆多バイト1文字を1文字として認識している。
console.log(str4.padStart(5, 'x'));		// asakuno	←☆指定数を超えた場合、埋めることはない(当たり前)。
console.log(str4.padStart(10, 'x'));	// xxxasakuno
console.log(str4.padEnd(10, 'x'));		// asakunoxxx
console.log(str4.padEnd(15, 'xyz'));	// asakunoxyzxyzxy

/*
 * 文字列を指定回数繰り返す。
 */
const str5 = 'asakuno'.repeat(5);
console.log(str5);	// asakunoasakunoasakunoasakunoasakuno
const str6 = 'asakuno'.repeat();
console.log(str6);	// <empty string>

/*
 * 文字列をユニコード正規化する。
 *	NFD	正規分解	⇒ギをキと゛に分ける(キ゛)。
 *	NFC	正規合成	⇒キと゛を合成する(ギ)。
 *	NFKD	互換分解	⇒㌐をキと゛とカと゛に分ける。
 *	NFKC	互換合成	⇒㌐をギガに分解後に合成する。
 */
console.log('以下、NFD.....................');
console.log('ギガ=>' + 'ギガ'.normalize('NFD'));			// ギガ=>ギガ
console.log('キ゛カ゛=>' + 'キ゛カ゛'.normalize('NFD'));	// キ゛カ゛=>キ゛カ゛
console.log('ｷﾞｶﾞ=>' + 'ｷﾞｶﾞ'.normalize('NFD'));			// ｷﾞｶﾞ=>ｷﾞｶﾞ
console.log('㌐=>' + '㌐'.normalize('NFD'));				// ㌐=>㌐
console.log('以下、NFC.....................');
console.log('ギガ=>' + 'ギガ'.normalize('NFC'));			// ギガ=>ギガ
console.log('キ゛カ゛=>' + 'キ゛カ゛'.normalize('NFC'));	// キ゛カ゛=>キ゛カ゛
console.log('ｷﾞｶﾞ=>' + 'ｷﾞｶﾞ'.normalize('NFC'));			// ｷﾞｶﾞ=>ｷﾞｶﾞ
console.log('㌐=>' + '㌐'.normalize('NFC'));				// ㌐=>㌐
console.log('以下、NFKD....................');
console.log('ギガ=>' + 'ギガ'.normalize('NFKD'));			// ギガ=>ギガ
console.log('キ゛カ゛=>' + 'キ゛カ゛'.normalize('NFKD'));	// キ゛カ゛=>キ ゙カ ゙
console.log('ｷﾞｶﾞ=>' + 'ｷﾞｶﾞ'.normalize('NFKD'));			// ｷﾞｶﾞ=>ギガ
console.log('㌐=>' + '㌐'.normalize('NFKD'));				// ㌐=>ギガ
console.log('以下、NFKC....................');
console.log('ギガ=>' + 'ギガ'.normalize('NFKC'));			// ギガ=>ギガ
console.log('キ゛カ゛=>' + 'キ゛カ゛'.normalize('NFKC'));	// キ゛カ゛=>キ ゙カ ゙
console.log('ｷﾞｶﾞ=>' + 'ｷﾞｶﾞ'.normalize('NFKC'));			// ｷﾞｶﾞ=>ギガ
console.log('㌐=>' + '㌐'.normalize('NFKC'));				// ㌐=>ギガ
console.log('ここまでユニコード正規化......全角を半角にしてほしかった。');


/*
 * 以下、グローバル変数利用。
 */
//var notGlobaleLetVariable = 20231010;	// var宣言のみ利用可能なようだ。
let notGlobaleLetVariable = 20231010;	// var宣言のみ利用可能という訳でもない。
function notGlobaleLetFunc() {
	notGlobaleLetVariable = '朝来野智博(グローバル変数)';
}
notGlobaleLetFunc();
console.log(notGlobaleLetVariable);	// 朝来野智博(グローバル変数)	←☆数列が表示されない。

/*
 * 以下、準グローバル変数利用。
 */
var notGlobaleEmp = 20231014;
function notGlobaleEmpFunc() {
	// ローカルスコープに対応した結果、この関数内限定で利用できる。
	notGlobaleEmp = '上書きテスト';
	console.log('関数内：' + notGlobaleEmp);	// 上書きテスト	←☆意図した結果が出てきた。
}
notGlobaleEmpFunc();
console.log('外部のまま：' + notGlobaleEmp);	// 上書きテスト	←☆意図した結果が出てきた(しかし、望んでいない)。

/*
 * 以下、準グローバル変数利用。
 */
var notGlobaleVar = 20231011;
function notGlobaleVarFunc() {
	// ローカルスコープに対応した結果、この関数内限定で利用できる。
	var notGlobaleVar = '朝来野智博(準グローバル変数)';
}
notGlobaleVarFunc();
console.log(notGlobaleVar);	// 20231011	←☆意図した結果が出てきた。

/*
 * 以下、ローカル変数利用。
 */
let letNotGlobaleVariable = 20231011;
function letNotGlobaleVariableFunc() {
	// ここでのvarは、関数内で宣言しているため、一応スコープが有効になっている。
	var letNotGlobaleVariable = '朝来野智博(準グローバル変数)準';
}
letNotGlobaleVariableFunc();
console.log(letNotGlobaleVariable);	// 20231011	←☆意図した結果が出てきた。

/*
 * 以下、グローバル変数利用。
 *	期待を裏切り、以下のプログラムはエラーになり、実行結果を得られない(しかし、よく考えれば、当然の結果)。
 */
//let letNotGlobaleVariableVar = 20231011;
//function letNotGlobaleVariableFunc() {
////err	letNotGlobaleVariableVar = '朝来野智博(グローバル変数)グローバル';
//}
//letNotGlobaleVariableFunc();
//console.log(letNotGlobaleVariableVar);	// 20231011	←☆変数は、let宣言してから使うのが大吉。
//	ここの結論は、関数外でのlet宣言変数は、関数内に影響しないということなのだろう。
//	かつ、グローバル変数として利用不可になるということ。


/*
 * 以下、準グローバル変数利用。
 */
var varNotBlock = 20231011;
if(true) {
	// ブロックには対応できず、ここで代入した値がブロックの外でも有効になっている。
	//	varのスコープは、関数内のみ有効という制限がある(ブロックスコープではないため、適用範囲が広い)。
	var varNotBlock = '朝来野智博(ブロック対応不可)';
}
console.log(varNotBlock);	// 朝来野智博(ブロック対応不可)	←☆意図していない結果が出てきた(意図した結果ではあるのだが)。

/*
 * 以下、ローカル変数利用。
 *	期待を裏切り、以下のプログラムはエラーになり、実行結果を得られない(しかし、よく考えれば、当然の結果)。
 */
//let letBlock = 20231011;
//if(true) {
//	var letBlock = '朝来野智博(ブロック対応可)';
//}
//console.log(letBlock);

/*
 * 以下、定数利用。
 */
function constNotGlobaleVariableFunc() {
//	ASAKUNO = '朝来野智博(const)';
	console.log('関数の外部でconst宣言された変数を呼び出す：' + ASAKUNO);
}
//constNotGlobaleVariableFunc();	←☆Uncaught TypeError: invalid assignment to const 'ASAKUNO'
constNotGlobaleVariableFunc();

/*
 * 以下、定数を関数内で再作成する。
 */
function constFuncInconstFunc() {
	const ASAKUNO = '朝来野智博(const)';	// 普通に許される挙動のようだ(ここで代入している値が使われる)。
	console.log('関数の外部でconst宣言された変数を関数内でconst再作成する：' + ASAKUNO);	// 朝来野智博(const)
}
constFuncInconstFunc();	// 問題ない。

function constNotGlobaleConstFunc() {
	const funcAsakuno = '関数内で宣言された朝来野智博(const)';
}
constNotGlobaleConstFunc();
//console.log('関数の中でconst宣言された変数を呼び出す：' + funcAsakuno);	// Uncaught ReferenceError: funcAsakuno is not defined


console.log('----------------------------------');

const now = new Date();
const today_notReplace = new Date(Date.now() + 9 * 3600000).toISOString();
console.log('今日(replaceなし版)：' + today_notReplace);	// 2024-03-02T18:32:07.288Z

const today_date = new Date(Date.now() + 9 * 3600000).toISOString().match(/.*T(.{8}).*/);
console.log('今日(時刻)：' + today_date[1]);	// 18:43:08

const today = new Date(Date.now() + 9 * 3600000).toISOString().replace(/[-]|T.*/g, '');
console.log('今日：' + today);	// 20240302

const nowEpoch = Date.now() + (0 + 9) * 3600 * 1000;	// 当日をUNIXエポックタイム(UTC)として取得。
const nowLocal = new Date(nowEpoch);	// その取得値を見やすいように整形。
console.log('UTC：' + nowEpoch + '--->整形結果：' + nowLocal + 'さらに整形：' + nowLocal.toISOString());	// UTC：1709417591720--->整形結果：Sat Mar 02 2024 22:13:11 GMT+0000 (Coordinated Universal Time)さらに整形：2024-03-02T22:13:11.720Z

const arrangeScheduled1 = new Date(2024, 3, 2);
const arrangeScheduled2 = new Date(Date.UTC(2024, 3, 2));

console.log('new Date(2024, 03, 02)          ：' + arrangeScheduled1);	// Tue Apr 02 2024 00:00:00 GMT+0000 (Coordinated Universal Time)
console.log('new Date(Date.UTC(2024, 03, 02))：' + arrangeScheduled2);	// Tue Apr 02 2024 00:00:00 GMT+0000 (Coordinated Universal Time)

//const leapYear20240229 = new Date(Date.now(2024, 2) - 1);
//console.log('2024年の2月末：' + leapYear20240229.toLocaleString());	// 3/2/2024, 1:40:59 PM	←☆何この結果？
const leapYear20240229 = new Date(new Date(2024, 2) - 1);
console.log('2024年の2月末：' + leapYear20240229.toLocaleString());	// 2/29/2024, 11:59:59 PM	←☆この形式結果は何？
console.log('2024年の2月末：' + leapYear20240229.toISOString());	// 2024-02-29T23:59:59.999Z

const leapYear2025022x = new Date(new Date(2025, 2) - 1);
console.log('2025年の2月末：' + leapYear2025022x.toISOString());	// 2025-02-28T23:59:59.999Z

const leapYear2026022x = new Date(new Date(2026, 2) - 1);
console.log('2026年の2月末：' + leapYear2026022x.toISOString());	// 2026-02-28T23:59:59.999Z

const leapYear2027022x = new Date(new Date(2027, 2) - 1);
console.log('2027年の2月末：' + leapYear2027022x.toISOString());	// 2027-02-28T23:59:59.999Z

const leapYear20280229 = new Date(new Date(2028, 2) - 1);
console.log('2028年の2月末：' + leapYear20280229.toISOString());	// 2028-02-29T23:59:59.999Z

console.log('----------------------------------');

//const targetDate = new Date(2024, 3, 4);	// なぜ、falseになる？
const targetDate = new Date(2024, 2, 4);	// true	←☆月指定は1引く必要があった。
//const targetDate = new Date();	// 当たり前だが、trueになる。
const isTargetDate = (
	targetDate.getFullYear() === now.getFullYear()
	&& targetDate.getMonth() === now.getMonth()
	&& targetDate.getDate() === now.getDate()
);

console.log('以下、現時間が9時間前になっている。');
console.log('今日(' + now + ')の日付か？\n' + targetDate + '\n' + isTargetDate);	// 以下、出力結果。
		// 今日(Mon Mar 04 2024 12:09:10 GMT+0000 (Coordinated Universal Time))の日付か？
		// Thu Apr 04 2024 00:00:00 GMT+0000 (Coordinated Universal Time)
		// false

const DAY_OF_MS = 24 * 3600 * 1000;
const today_sub_goal = (now - targetDate) / DAY_OF_MS;
console.log('今日(' + now + ')の日付か？\n' + targetDate + '\n' + DAY_OF_MS + '\n' + today_sub_goal);
console.log(today_sub_goal >= 0 && today_sub_goal < DAY_OF_MS);	// true

console.log('----------------------------------');

console.log('指定無形式の現在時刻：' + now.toLocaleString());		// 3/4/2024, 1:05:07 PM
console.log('日本語形式の現在時刻：' + now.toLocaleString('ja'));	// 2024/3/4 13:04:31

console.log('----------------------------------');

const serverOffset = 9 * 3600 * 1000;
const serverTime = new Date(now * 1 + serverOffset);
const offsetDataNow = serverTime.toISOString().replace(/(\..*|[^0-9])/g, '');
console.log(now, serverOffset, serverTime, offsetDataNow);
console.log(now + '\n' +  serverOffset + '\n' + serverTime + '\n' + offsetDataNow);
		// Mon Mar 04 2024 13:24:22 GMT+0000 (Coordinated Universal Time)
		// 32400000
		// Mon Mar 04 2024 22:24:22 GMT+0000 (Coordinated Universal Time)
		// 20240304222422

console.log('----------------------------------');
console.log('以下、タイムゾーンに追従。');

console.log(now + '\n' + now.toLocaleString('ja', {timeZone: 'Asia/Tokyo'}));
		// Mon Mar 04 2024 13:46:54 GMT+0000 (Coordinated Universal Time)
		// 2024/3/4 22:46:54

console.log('----------------------------------');
console.log('- Dateオブジェクト形式変換 -------');

console.log( now );	// Date Tue Mar 05 2024 23:09:12 GMT+0900 (Japan Standard Time)
console.log( now.toLocaleString('jp', {dateStyle: 'long'}) );	// March 5, 2024
console.log( now.toLocaleString('jp', {timeStyle: 'medium'}) );	// 2:09:12 PM
console.log( now.toLocaleString('jp', {dateStyle: 'full', timeStyle: 'short'}) );	// Tuesday, March 5, 2024 at 2:09 PM
console.log('---');
console.log(now.toLocaleDateString('jp', {dateStyle: 'long'}));	// March 5, 2024
console.log(now.toLocaleTimeString('jp', {timeStyle: 'medium'}));	// 2:13:50 PM
console.log(now.toLocaleTimeString('jp', {timeStyle: 'medium', hour12: false}));	// 14:14:58

//	(function(self) {
//		var testVar = 1;
//		console.log('即時関数呼び出し時のthis値：' + self + 'グローバル変数値：' + testVar);
//		testVar++;
//	})(this);

(function(arg) {
	var testVar = 9;
	var testFunc = () => '即時関数呼び出し時の引数値：' + arg
	console.log(testFunc() + 'グローバル変数値：' + testVar);	// あぁ〜グローバル変数値：9
	testVar++;
})('あぁ〜');

var testVarGlobal = 1;
//err	console.log('即時関数値[' + testVar + ']グローバル変数値(外部出し)：' + testVarGlobal);
console.log('グローバル変数値(外部出し)：' + testVarGlobal);
testVarGlobal++;

function createLocalFunction(arg) {
	var localVar = 0;
	return (localArg) => {
//			var localVar = 0;
			localVar += (localArg || 1);
			console.log('グローバルvar変数値(唐突な出力)：' + testVarGlobal + '[' + localVar + ']' + arg + ' ' + localArg);
			return localVar;
		};
}
var funcLocalVar = createLocalFunction();
console.log('funcLocalVar(2)：' + funcLocalVar(2));
console.log('funcLocalVar( )：' + funcLocalVar());
console.log('funcLocalVar(5)：' + funcLocalVar(5));
console.log('funcLocalVar( )：' + funcLocalVar());

console.log('----------------------------------');



/* vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=javascript noexpandtab: */
