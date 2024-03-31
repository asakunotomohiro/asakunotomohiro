"use strict";


// ダイアログ出力。
console.log("基礎知識5種類の勉強のうち、配列。");

/*
 * 以下、配列宣言。
 */
let asakuno = [20220129, 20220130, 20220131, 20220132, 20220133, 20220134, ];


console.log("配列要素1番目：" + asakuno[0]);
console.log("配列要素2番目：" + asakuno[1]);
console.log("配列要素3番目：" + asakuno[2]);
console.log("配列要素4番目：" + asakuno[3]);
console.log("配列要素5番目：" + asakuno[4]);
console.log("配列要素6番目：" + asakuno[5]);
console.log("配列要素7番目：" + asakuno[6]);
// 出力結果。
//			配列要素1番目：20220129
//			配列要素2番目：20220130
//			配列要素3番目：20220131
//			配列要素4番目：20220132
//			配列要素5番目：20220133
//			配列要素6番目：20220134
//			配列要素7番目：undefined

/*
 * 以下、配列への代入。
 */
asakuno[0] = "朝来野智博";
asakuno[6] = "asakuno";
console.log("配列要素変更1番目：" + asakuno[0]);
console.log("配列要素追加7番目：" + asakuno[6]);
// 出力結果。
//			配列要素変更1番目：朝来野智博
//			配列要素追加7番目：asakuno

/*
 * 以下、二次元配列。
 */
let tomohiro = [
			['asakuno', "tomohiro", ],
			[4401, 616432, 7, ],
			["朝来野", "智博", ],
		];
console.log("2次元配列[0][0]：" + tomohiro[0][0]);
console.log("2次元配列[1][2]：" + tomohiro[1][2]);
console.log("2次元配列[2][1]：" + tomohiro[2][1]);
// 以下、出力結果。
//			2次元配列[0][0]：asakuno
//			2次元配列[1][2]：7
//			2次元配列[2][1]：智博

console.log('----------------------------------');
console.log('\t以下、mapメソッドの利用。');

asakuno = [
		{ name100: "asakuno100,asakuno101", name999: "tomohiro109,tomohiro119", },
		{ name100: "asakuno200,asakuno201", name999: "tomohiro209,tomohiro219", },
		{ name100: "asakuno300,asakuno301", name999: "tomohiro309,tomohiro319", },
	];
tomohiro = asakuno.map(name => name.name100);
console.log('連想配列の名前100取りだし：' + tomohiro);	// asakuno100,asakuno101,asakuno200,asakuno201,asakuno300,asakuno301
tomohiro = asakuno.map(name => name.name999);
console.log('連想配列の名前999取りだし：' + tomohiro);	// tomohiro109,tomohiro119,tomohiro209,tomohiro219,tomohiro309,tomohiro319

console.log('----------------------------------');
console.log('\t以下、filterメソッドの利用。');

asakuno = [
		"asakuno100", "asakuno101", "tomohiro109", "tomohiro119",
		"asakuno200", "asakuno201", "tomohiro209", "tomohiro219",
		"asakuno300", "asakuno301", "tomohiro309", "tomohiro311",
	];
tomohiro = asakuno.filter(name => name.endsWith("1"));
console.log('連想配列の名前末尾1のみ取りだし：' + tomohiro);	// asakuno101,asakuno201,asakuno301,tomohiro311

console.log('----------------------------------');
console.log('\t以下、someメソッドの利用(条件に一つでもあれば、true)。');

asakuno = [
		"asakuno101", "asakuno102", "tomohiro103", "tomohiro114",
	];
tomohiro = asakuno.some(name => name.endsWith("3"));
console.log('連想配列の名前末尾3(有)：' + tomohiro);	// true

tomohiro = asakuno.some(name => name.endsWith("9"));
console.log('連想配列の名前末尾9(無)：' + tomohiro);	// false

console.log('----------------------------------');
console.log('\t以下、everyメソッドの利用(条件にすべてあれば、true)。');

asakuno = [
		"asakuno101", "asakuno101", "tomohiro101", "tomohiro101",
	];
tomohiro = asakuno.every(name => name.endsWith('1'));
console.log('連想配列の名前末尾1(すべて一致)：' + tomohiro);	// true

tomohiro = asakuno.every(name => name.startsWith('a'));
console.log('連想配列の名前先頭a(異なるのがある)：' + tomohiro);	// false

console.log('----------------------------------');
console.log('\t以下、reduceメソッドの利用。');

asakuno = [
		"asakuno101", "asakuno101", "tomohiro101", "tomohiro101",
	];
tomohiro = asakuno.reduce((a, b) => a + b);
console.log('連想配列の名前結合：' + tomohiro);	// asakuno101asakuno101tomohiro101tomohiro101
tomohiro = asakuno.reduce((a, b) => a + ',' + b);
console.log('連想配列の名前結合：' + tomohiro);	// asakuno101,asakuno101,tomohiro101,tomohiro101
tomohiro = asakuno.reduce((a, _) => a + ',' + a);
console.log('連想配列の名前結合：' + tomohiro);	// asakuno101,asakuno101,asakuno101,asakuno101,asakuno101,asakuno101,asakuno101,asakuno101
tomohiro = asakuno.reduce((a, b) => a + b, "スタート--->");
console.log('連想配列の名前結合：' + tomohiro);	// スタート--->asakuno101asakuno101tomohiro101tomohiro101
console.log('---');

asakuno = [
		"asakuno101", "asakuno102", "tomohiro101", "asakuno101", "tomohiro102", "tomohiro102", "asakuno101",
	];
//asakuno = [
//		101, 102, 101, 101, 102, 102, 101,
//	];
tomohiro = asakuno.reduce((a, b) => {
	console.log('a--->' + a + ':b--->' + b);
							a[b] = (a[b] || 0 ) + 1;
							return a;
				}, {});	// TODO: オブジェクト型を動かせない。
console.log('連想配列の名前カウント：' + tomohiro);	// 別場所で解決(オブジェクト指向の勉強として)。

console.log('---');
asakuno = [
		"1", "2", "3", "4",
	];
tomohiro = asakuno.reduce((a, b) => a + b);
console.log('連想配列の合算：' + tomohiro);	// 1234
console.log('---');
tomohiro = asakuno.reduce((a, b) => [a, b]);
console.log('連想配列の配列作成：' + tomohiro);	// 1,2,3,4
console.log('連想配列の配列作成[0, 1]：' + tomohiro[0] + '<>' + tomohiro[1]);	// 1,2,3<>4	←☆aにまとめるため、こうなる。
const asakunotomohiro = [];
tomohiro = asakuno.map((value, index, array) => {
		if( index % 2 === 0 ) {
			// 偶数を飛ばす。
		}
		else{
			asakunotomohiro.push([array[index], array[index+1]]);
		}
	});
console.log('連想配列の配列作成：' + asakunotomohiro);	// 2,3,4,
console.log('連想配列の配列作成[0, 1]：' + asakunotomohiro[0] + '<>' + asakunotomohiro[1]);	// 2,3<>4,
console.log('連想配列の配列作成：' + tomohiro);	// ,,,
console.log('連想配列の配列作成[0, 1]：' + tomohiro[0] + '<>' + tomohiro[1]);	// undefined<>undefined
console.log('---');
asakuno = [
		'1', '2', '3', '4', '5', '6', 'a', 'b',
	];
tomohiro = asakuno.reduce((ret, value, index, array) => {
		if( index % 2 === 0 ) {
			// 偶数を飛ばす(2の倍数)。
			ret.push([array[index], array[index+1]]);
		}
		else{
		}
		return ret;
	}, []);
console.log('連想配列の配列作成：' + tomohiro);	// 1,2,3,4,5,6,a,b
console.log('連想配列の配列作成[0, 1]：' + tomohiro[0] + '<>' + tomohiro[1]);	// 1,2<>3,4
tomohiro.forEach(value => console.log(value));
tomohiro = asakuno.reduce((ret, value, index, array) => {
		if( index % 3 === 0 ) {
			// 3の倍数を飛ばす。
			ret.push([array[index], array[index+1], array[index+2]]);
		}
		else{
		}
		return ret;
	}, []);
console.log('連想配列の配列作成：' + tomohiro);	// 1,2,3,4,5,6,a,b
console.log('連想配列の配列作成[0, 1]：' + tomohiro[0] + '<>' + tomohiro[1]);	// 1,2<>3,4
tomohiro.forEach(value => console.log(value));
console.log('---');

asakuno = [
		"1", "2", "3", "4",
	];
tomohiro = asakuno.reduce((a, b) => parseInt(a, 10) + parseInt(b, 10));	// 文字列を10進数に変換。
console.log('連想配列の合算：' + tomohiro);	// 10
console.log('---');

asakuno = [
		1, 2, 3, 4,
	];
tomohiro = asakuno.reduce((a, b) => a + b);
console.log('連想配列の合算：' + tomohiro);	// 10


console.log('----------------------------------');

console.log('以下、コンストラクタ利用の配列作成。');
const arrayConstructor = new Array(20231015, 'asakuno',);
console.log('配列内容：' + arrayConstructor);
arrayConstructor.push('tomohiro');	// 末尾要素に追加。
arrayConstructor.unshift('JavaScript');	// 先頭要素に追加。
console.log('配列内容：' + arrayConstructor);	// JavaScript,20231015,asakuno,tomohiro
console.log('先頭取り出し：' + arrayConstructor.shift());
console.log('末尾取り出し：' + arrayConstructor.pop());
console.log('配列内容：' + arrayConstructor);	// 20231015,asakuno

console.log('----------------------------------');

const arrayFrom = Array.from(
		{length: 5},	// 要素数5個の配列作成
		function(_value, index) {
			return (index+100) * 10;
		}
	);
//	公式仕様：https://developer.mozilla.org/ja/docs/Web/JavaScript/Reference/Global_Objects/Array/from
console.log('Array.fromの結果：' + arrayFrom);	// 1000,1010,1020,1030,1040

console.log('----------------------------------');

console.log('以下、失敗している(ハッシュではオブジェクトと認識してくれない？)。');
const asakunoHash = Array.from({asakuno: '朝来野', tomohiro: '智博'});
asakunoHash.forEach(function(key) {
	console.log('オブジェクト内容を配列に変換後の出力結果：' + key.value + key.key + key);
});
console.log('オブジェクト内容を一気に放出：' + asakunoHash);	// 	←☆何も出てこない(作れていない？)。

console.log('----------------------------------');

const asakunoArrayList = Array.from(
				{length: 5},
				function(_value, index) {
					return index * 10;
				}
			);
console.log(asakunoArrayList);

console.log('- お試し実行 ---------------------');
Array.from({length: 5}, function(...args){console.log(args);});
//	Array [ undefined, 0 ]
//	Array [ undefined, 1 ]
//	Array [ undefined, 2 ]
//	Array [ undefined, 3 ]
//	Array [ undefined, 4 ]

console.log('- 全角カタカナを半角カタカナに変換 ---');

// https://www.yoheim.net/blog.php?q=20191101
//	lintが反応するため、以下、その部分を改良し、使い回すためにkanaMapを関数外に移動した。
	const kanaMap = {
		"ガ": "ｶﾞ", "ギ": "ｷﾞ", "グ": "ｸﾞ", "ゲ": "ｹﾞ", "ゴ": "ｺﾞ",
		"ザ": "ｻﾞ", "ジ": "ｼﾞ", "ズ": "ｽﾞ", "ゼ": "ｾﾞ", "ゾ": "ｿﾞ",
		"ダ": "ﾀﾞ", "ヂ": "ﾁﾞ", "ヅ": "ﾂﾞ", "デ": "ﾃﾞ", "ド": "ﾄﾞ",
		"バ": "ﾊﾞ", "ビ": "ﾋﾞ", "ブ": "ﾌﾞ", "ベ": "ﾍﾞ", "ボ": "ﾎﾞ",
		"パ": "ﾊﾟ", "ピ": "ﾋﾟ", "プ": "ﾌﾟ", "ペ": "ﾍﾟ", "ポ": "ﾎﾟ",
		"ヴ": "ｳﾞ", "ヷ": "ﾜﾞ", "ヺ": "ｦﾞ",
		"ア": "ｱ", "イ": "ｲ", "ウ": "ｳ", "エ": "ｴ", "オ": "ｵ",
		"カ": "ｶ", "キ": "ｷ", "ク": "ｸ", "ケ": "ｹ", "コ": "ｺ",
		"サ": "ｻ", "シ": "ｼ", "ス": "ｽ", "セ": "ｾ", "ソ": "ｿ",
		"タ": "ﾀ", "チ": "ﾁ", "ツ": "ﾂ", "テ": "ﾃ", "ト": "ﾄ",
		"ナ": "ﾅ", "ニ": "ﾆ", "ヌ": "ﾇ", "ネ": "ﾈ", "ノ": "ﾉ",
		"ハ": "ﾊ", "ヒ": "ﾋ", "フ": "ﾌ", "ヘ": "ﾍ", "ホ": "ﾎ",
		"マ": "ﾏ", "ミ": "ﾐ", "ム": "ﾑ", "メ": "ﾒ", "モ": "ﾓ",
		"ヤ": "ﾔ", "ユ": "ﾕ", "ヨ": "ﾖ",
		"ラ": "ﾗ", "リ": "ﾘ", "ル": "ﾙ", "レ": "ﾚ", "ロ": "ﾛ",
		"ワ": "ﾜ", "ヲ": "ｦ", "ン": "ﾝ",
		"ァ": "ｧ", "ィ": "ｨ", "ゥ": "ｩ", "ェ": "ｪ", "ォ": "ｫ",
		"ッ": "ｯ", "ャ": "ｬ", "ュ": "ｭ", "ョ": "ｮ",
		"。": "｡", "、": "､", "ー": "ｰ", "「": "｢", "」": "｣", "・": "･"
	};
function zenkana2HankanaWeb(str) {
	const reg = new RegExp('(' + Object.keys(kanaMap).join('|') + ')', 'g');
	//const reg = new RegExp( Object.keys(kanaMap).join('|'), 'g');
	// 1. mapのキーをパイプ記号区切りで1つの文字列に変換する。
	// 2. 引数のstr変数から1文字ずつ取り出して、無名関数の引数に渡している(語弊のある表現)。
	//		※パイプ記号区切りにしている理由は、正規表現の一つとして認識させるため。
	// 3. 無名関数内部で、kanaMapの値を取り出している(str変数の1文字をキーにしているため、取り出せる)。
	return str
			.replace(reg, function (_, match) {
			//.replace(reg, function (match) {
//console.log('引数のmatchとは？' + match);
					return kanaMap[match];
				})
			.replace(/゛/g, 'ﾞ')
			.replace(/゜/g, 'ﾟ');
}
//function zenkana2HankanaMyme(str) {
//	const ret = [];	// 戻り値
//	return 
//	if( str.
//}

// 使用例
const webret4zenkana2hankana = zenkana2HankanaWeb('アシタハイイテンキカナ、ブーヴー');  // ｱｼﾀﾊｲｲﾃﾝｷｶﾅ､ﾌﾞｰｳﾞｰ
console.log('Web版の変換結果：' + webret4zenkana2hankana);
console.log('Web版の変換結果：' + zenkana2HankanaWeb('あ゜ア゛いい゜イイう゜ウ亜゛え゜エ。1２お゜オ゛') );	// あﾟｱﾞいいﾟｲｲうﾟｳ亜ﾞえﾟｴ｡1２おﾟｵﾞ

console.log('- - - 以下、私版 - - -');
	const kanaMapMy = {
		'ガ': 'ｶﾞ', 'ギ': 'ｷﾞ', 'グ': 'ｸﾞ', 'ゲ': 'ｹﾞ', 'ゴ': 'ｺﾞ',
		'ザ': 'ｻﾞ', 'ジ': 'ｼﾞ', 'ズ': 'ｽﾞ', 'ゼ': 'ｾﾞ', 'ゾ': 'ｿﾞ',
		'ダ': 'ﾀﾞ', 'ヂ': 'ﾁﾞ', 'ヅ': 'ﾂﾞ', 'デ': 'ﾃﾞ', 'ド': 'ﾄﾞ',
		'バ': 'ﾊﾞ', 'ビ': 'ﾋﾞ', 'ブ': 'ﾌﾞ', 'ベ': 'ﾍﾞ', 'ボ': 'ﾎﾞ',
		'パ': 'ﾊﾟ', 'ピ': 'ﾋﾟ', 'プ': 'ﾌﾟ', 'ペ': 'ﾍﾟ', 'ポ': 'ﾎﾟ',
		'ヴ': 'ｳﾞ', 'ヷ': 'ﾜﾞ', 'ヺ': 'ｦﾞ',
		'ア': 'ｱ', 'イ': 'ｲ', 'ウ': 'ｳ', 'エ': 'ｴ', 'オ': 'ｵ',
		'カ': 'ｶ', 'キ': 'ｷ', 'ク': 'ｸ', 'ケ': 'ｹ', 'コ': 'ｺ',
		'サ': 'ｻ', 'シ': 'ｼ', 'ス': 'ｽ', 'セ': 'ｾ', 'ソ': 'ｿ',
		'タ': 'ﾀ', 'チ': 'ﾁ', 'ツ': 'ﾂ', 'テ': 'ﾃ', 'ト': 'ﾄ',
		'ナ': 'ﾅ', 'ニ': 'ﾆ', 'ヌ': 'ﾇ', 'ネ': 'ﾈ', 'ノ': 'ﾉ',
		'ハ': 'ﾊ', 'ヒ': 'ﾋ', 'フ': 'ﾌ', 'ヘ': 'ﾍ', 'ホ': 'ﾎ',
		'マ': 'ﾏ', 'ミ': 'ﾐ', 'ム': 'ﾑ', 'メ': 'ﾒ', 'モ': 'ﾓ',
		'ヤ': 'ﾔ', 'ユ': 'ﾕ', 'ヨ': 'ﾖ',
		'ラ': 'ﾗ', 'リ': 'ﾘ', 'ル': 'ﾙ', 'レ': 'ﾚ', 'ロ': 'ﾛ',
		'ワ': 'ﾜ', 'ヲ': 'ｦ', 'ン': 'ﾝ',
		'ァ': 'ｧ', 'ィ': 'ｨ', 'ゥ': 'ｩ', 'ェ': 'ｪ', 'ォ': 'ｫ',
		'ッ': 'ｯ', 'ャ': 'ｬ', 'ュ': 'ｭ', 'ョ': 'ｮ',
		'。': '｡', '、': '､', 'ー': 'ｰ', '「': '｢', '」': '｣', '・': '･',
		'゛': 'ﾞ', '゜':  'ﾟ',
	};

console.log('以下、動作確認。');
const test20231123 = {'あ':'ア', 'い':'イ',};
console.log('オブジェクトの扱い確認：' + Object.keys(test20231123) );			// あ,い
console.log('オブジェクトの扱い確認：' + Object.keys(test20231123).join('|') );	// あ|い
console.log('オブジェクトの扱い確認：' + test20231123['あ'] );	// ア
console.log('オブジェクトの扱い確認：' + test20231123['い'] );	// イ

console.log('以下、本格関数。');
function zenkana2HankanaMy(str) {
	// 1. mapのキーをパイプ記号区切りで1つの文字列に変換する。
	const string = Object.keys(kanaMapMy).join('|');
	const reg = new RegExp(`(${string})`, 'g');
	// 2. 引数のstr変数から置換用の正規表現にマッチした部分が1つずつmatch変数に渡され、置換される(マッチした部分がなくなるまで繰り返す)。
	// 3. 無名関数内部で、kanaMapMyの値を取り出して置換実施(str変数の1文字をキーにしているため、取り出せる)。
	return str.replace(reg, function (_, match) {
//console.log('無名関数の引数：' + match);
					return kanaMapMy[match];
				});
}
console.log('自作版の変換結果：' + zenkana2HankanaMy('アシタハイイテンキカナ、ブーヴー') );		// ｱｼﾀﾊｲｲﾃﾝｷｶﾅ､ﾌﾞｰｳﾞｰ
console.log('自作版の変換結果：' + zenkana2HankanaMy('あ゜ア゛いい゜イイう゜ウ亜゛え゜エ。1２お゜オ゛') );	// あﾟｱﾞいいﾟｲｲうﾟｳ亜ﾞえﾟｴ｡1２おﾟｵﾞ


console.log('以下、文字コード利用のお試し版。');
function zenkana2HankanaCode(str) {
	const charCodeJapA = 'ア'.charCodeAt(0);	// 全角カタカナ
	const charCodeJapa = 'ｱ'.charCodeAt(0);	// 半角カタカナ
	const charCodeAa = charCodeJapA - charCodeJapa;	// 文字コードの差分確認
	const charCodeJapB = 'イ'.charCodeAt(0);	// 全角カタカナ
	const charCodeJapb = 'ｲ'.charCodeAt(0);	// 半角カタカナ
	const charCodeBb = charCodeJapB - charCodeJapb;	// 文字コードの差分確認
console.log('charCodeAa：' + charCodeAa);
console.log('charCodeBb：' + charCodeBb);
console.log('charCodeAa：' + String.fromCharCode('ア'.charCodeAt(0) - charCodeAa));
console.log('charCodeAa：' + String.fromCharCode('ア'.charCodeAt(0) - charCodeAa + 1));
console.log('charCodeAa：' + String.fromCharCode('ア'.charCodeAt(0) - charCodeAa + 2));
console.log('charCodeAa：' + String.fromCharCode('イ'.charCodeAt(0) - charCodeAa));	// 半角カナのウ
console.log('charCodeAa：' + String.fromCharCode('イ'.charCodeAt(0) - charCodeAa - 1));	// 半角カナのイ
console.log('charCodeAa：' + String.fromCharCode('ウ'.charCodeAt(0) - charCodeAa));	// 半角カナのオ
console.log('charCodeAa：' + String.fromCharCode('ウ'.charCodeAt(0) - charCodeAa - 1));	// 半角カナのエ
	const string = Object.keys(kanaMapMy).join('|');
	const reg = new RegExp(`(${string})`, 'g');
	return str.replace(reg, function (_, match) {
//console.log('無名関数の引数：' + match);
					const matchCharCode = match.charCodeAt(0);
					return String.fromCharCode(matchCharCode - charCodeAa);
				});
}
console.log('自作版の文字コード利用結果：' + zenkana2HankanaCode('アシタハイイテンキカナ、ブーヴー') );		// ｱｼﾀﾊｲｲﾃﾝｷｶﾅ､ﾌﾞｰｳﾞｰ
console.log('自作版の文字コード利用結果：' + zenkana2HankanaCode('あ゜ア゛いい゜イイう゜ウ亜゛え゜エ。1２お゜オ゛') );	// あﾟｱﾞいいﾟｲｲうﾟｳ亜ﾞえﾟｴ｡1２おﾟｵﾞ

console.log('-chatGPT---------------------------------');

let inputString = "OPQabc123@#$";

const resultString = inputString.replace(/abc|@#/g, function(match) {
    if (match === "abc") {
        return "()";
    } else if (match === "@#") {
        return "-+";
    }
});

console.log(resultString);

function convertKanaChatGPT(inputString) {
    return inputString.replace(/[Ａ-Ｚａ-ｚ０-９－　]/g, function(match) {
        const charCode = match.charCodeAt(0);
        if (charCode >= 65281 && charCode <= 65374) {
            // 全角カタカナの範囲
            return String.fromCharCode(charCode - 65248);
        } else if (charCode === 12288) {
            // 全角スペース
            return String.fromCharCode(32); // 半角スペースに変換
        } else {
            return match;
        }
    });
}

inputString = "アイウＡＢＣ１２３－　";
let resultChatGPT = convertKanaChatGPT(inputString);
console.log('chatGPTによる全角カタカナを半角カタカナへの変換結果：' + resultChatGPT);	// 全角カタカナが変換されないバグがある。

function convertKanaChatGPTKai(inputString) {
	return inputString.replace(/[\u30A1-\u30F6]/g, function(match) {
//	return inputString.replace(/[\uff66-\uff9f]/g, function(match) {
//	return inputString.replace(/[\u30a1-\u30f6]/g, function(match) {
//	return inputString.replace(/[\uff66-\uff9f]/g, function(match) {
		const charCode = match.charCodeAt(0);
		// 全角カタカナを半角カタカナに変換
console.log(match);
//		if (charCode >= 0x30a1 && charCode <= 0x30f6) {
		if (charCode >= 0x3041 && charCode <= 0x3096) {
			return String.fromCharCode(charCode - 0x60);
//			return String.fromCharCode(charCode - 0xfee0);
		}
	});
}

resultChatGPT = convertKanaChatGPTKai(inputString);
console.log('chatGPTによる全角カタカナを半角カタカナへの変換結果：' + resultChatGPT);	// 

console.log('----------------------------------');

let copyOriginalArray = Array.from(
		{length:( 10 - 1) / 1 + 1},
		function(_vv, ii) {
			return 10 + ( ii * 1)
		}
	);
console.log('オリジナル配列内容：' + copyOriginalArray);	// 10,11,12,13,14,15,16,17,18,19
let copyShallowArray = copyOriginalArray;
console.log('浅いコピー配列内容：' + copyShallowArray);	// 10,11,12,13,14,15,16,17,18,19

console.log('配列先頭要素に"abc"を代入');
copyOriginalArray[0] = 'abc';
console.log('オリジナル配列内容：' + copyOriginalArray);	// abc,11,12,13,14,15,16,17,18,19
console.log('浅いコピー配列内容：' + copyShallowArray);	// abc,11,12,13,14,15,16,17,18,19

console.log('---	シャローコピー(気づかない例)。');
let copyDeepArray = Array.from(copyOriginalArray);
console.log('オリジナル配列内容：' + copyOriginalArray);	// abc,11,12,13,14,15,16,17,18,19
console.log('深くないコピー配列内容：' + copyDeepArray);	// abc,11,12,13,14,15,16,17,18,19
console.log('---');
console.log('配列先頭要素に"def"を代入');
copyOriginalArray[0] = 'def';
console.log('オリジナル配列内容：' + copyOriginalArray);	// def,11,12,13,14,15,16,17,18,19
console.log('深くないコピー配列内容：' + copyDeepArray);	// abc,11,12,13,14,15,16,17,18,19

console.log('---	シャローコピー。');
copyOriginalArray = [
		[10, 20, 30,],
		[40, 50, 60,],
		[70, 80, 90,],
	];
copyDeepArray = Array.from(copyOriginalArray);
console.log('オリジナル配列内容：' + copyOriginalArray);	// 10,20,30,40,50,60,70,80,90
console.log('深くないコピー配列内容：' + copyDeepArray);	// 10,20,30,40,50,60,70,80,90
console.log('配列先頭要素に"def"を代入および');
copyOriginalArray[0] = 'def';
copyOriginalArray[1][2] = 'ghi';	//	←☆コピー元の変更。
console.log('オリジナル配列内容：' + copyOriginalArray);	// def,40,50,ghi,70,80,90
console.log('深くないコピー配列内容：' + copyDeepArray);	// 10,20,30,40,50,ghi,70,80,90	←☆コピー元の変更がコピー先に影響している。

console.log('----------------------------------');

console.log('---	シャローコピー(スライスメソッド利用)。');
copyOriginalArray = [
		[10, 20, 30,],
		[40, 50, 60,],
		[70, 80, 90,],
	];
copyDeepArray = copyOriginalArray.slice();
console.log('オリジナル配列内容：' + copyOriginalArray);	// 10,20,30,40,50,60,70,80,90
console.log('深くないコピー配列内容：' + copyDeepArray);	// 10,20,30,40,50,60,70,80,90
console.log('配列先頭要素に"def"を代入および');
copyOriginalArray[0] = 'def';
copyOriginalArray[1][2] = 'ghi';	//	←☆コピー元の変更。
console.log('オリジナル配列内容：' + copyOriginalArray);	// def,40,50,ghi,70,80,90
console.log('深くないコピー配列内容：' + copyDeepArray);	// 10,20,30,40,50,ghi,70,80,90	←☆コピー元の変更がコピー先に影響している。

console.log('----------------------------------');

console.log('---	シャローコピー(コンキャット利用)。');
copyOriginalArray = [
		[10, 20, 30,],
		[40, 50, 60,],
		[70, 80, 90,],
	];
copyDeepArray = copyOriginalArray.concat();
console.log('オリジナル配列内容：' + copyOriginalArray);	// 10,20,30,40,50,60,70,80,90
console.log('深くないコピー配列内容：' + copyDeepArray);	// 10,20,30,40,50,60,70,80,90
console.log('配列先頭要素に"def"を代入および');
copyOriginalArray[0] = 'def';
copyOriginalArray[1][2] = 'ghi';	//	←☆コピー元の変更。
console.log('オリジナル配列内容：' + copyOriginalArray);	// def,40,50,ghi,70,80,90
console.log('深くないコピー配列内容：' + copyDeepArray);	// 10,20,30,40,50,ghi,70,80,90	←☆コピー元の変更がコピー先に影響している。

console.log('----------------------------------');

console.log('---	シャローコピー(assign利用)。');
copyOriginalArray = [
		[10, 20, 30,],
		[40, 50, 60,],
		[70, 80, 90,],
	];
//copyDeepArray = '';	←☆空にするのは失敗する。
copyDeepArray = [];	// 今までの結果と同じ。
//copyDeepArray = [	←☆今までの結果と同じ。
//		[100, 123, 456,],
//	];
Object.assign(copyDeepArray, copyOriginalArray);
console.log('オリジナル配列内容：' + copyOriginalArray);	// 10,20,30,40,50,60,70,80,90
console.log('深くない　配列内容：' + copyDeepArray);	// 10,20,30,40,50,60,70,80,90
console.log('配列先頭要素に"def"を代入および');
copyOriginalArray[0] = 'def';
copyOriginalArray[1][2] = 'gh';	//	←☆コピー元の変更。
console.log('オリジナル配列内容：' + copyOriginalArray);	// def,40,50,gh,70,80,90
console.log('深くない　配列内容：' + copyDeepArray);		// 10,20,30,40,50,gh,70,80,90	←☆コピー元の変更がコピー先に影響している。

console.log('----------------------------------');

//console.log('---	ディープコピー(自作関数利用)。');
//function deepCopy(obj) {
//	if (obj === null || typeof obj !== 'object') {
//		return obj;
//	}
//
//	let copy = Array.isArray(obj) ? [] : {};
//
//	Object.keys(obj).forEach(key => {
//		copy[key] = deepCopy(obj[key]);
//	});
//
//	return copy;
//}
//
//copyOriginalArray = [
//		[10, 20, 30,],
//		[40, 50, 60,],
//		[70, 80, 90,],
//	];
//copyDeepArray = Object.assign(copyOriginalArray);
//console.log('オリジナル配列内容：' + copyOriginalArray);	// 10,20,30,40,50,60,70,80,90
//console.log('深くない　配列内容：' + copyDeepArray);	// 10,20,30,40,50,60,70,80,90
//console.log('配列先頭要素に"def"を代入および');
//copyOriginalArray[0] = 'def';
//copyOriginalArray[1][2] = 'gh';	//	←☆コピー元の変更。
//console.log('オリジナル配列内容：' + copyOriginalArray);	// def,40,50,gh,70,80,90
//console.log('深くない　配列内容：' + copyDeepArray);		// 10,20,30,40,50,gh,70,80,90	←☆コピー元の変更がコピー先に影響している。


console.log('----------------------------------');

//	以下、外部モジュール(Node.jsのlodash)を導入(npm install lodash)しなければ使えない。
//const _ = require('lodash');
//import _ from 'lodash';
//
//console.log('---	ディープコピー(ライブラリ利用)。');
//copyOriginalArray = [
//		[10, 20, 30,],
//		[40, 50, 60,],
//		[70, 80, 90,],
//	];
//copyDeepArray = _.cloneDeep(copyOriginalArray);
//console.log('オリジナル配列内容：' + copyOriginalArray);	// 10,20,30,40,50,60,70,80,90
//console.log('深くない　配列内容：' + copyDeepArray);	// 10,20,30,40,50,60,70,80,90
//console.log('配列先頭要素に"def"を代入および');
//copyOriginalArray[0] = 'def';
//copyOriginalArray[1][2] = 'gh';	//	←☆コピー元の変更。
//console.log('オリジナル配列内容：' + copyOriginalArray);	// def,40,50,gh,70,80,90
//console.log('深くない　配列内容：' + copyDeepArray);		// 10,20,30,40,50,gh,70,80,90	←☆コピー元の変更がコピー先に影響している。


console.log('----------------------------------');

const fromArray = Array.from( {length: 5},
			(_, ii) => {
				const numberPart = ( 90 + ii * 10 ).toString().padStart(4, '0');
				return `a${numberPart}_b`;
			}
		);
console.log('fromArray：' + fromArray);

// 末尾の文字を書き換えた新しい配列を生成
const modifiedArray = fromArray.map(
			(item) =>{
				// 末尾の文字を取得
				//const lastChar = item.slice(-1);

				// 末尾の文字を書き換えた新しい文字列を生成
				const modifiedItem = item.slice(0, -1) + 'c';

				return modifiedItem;
			}
		);
console.log('modified ：' + modifiedArray);


console.log('----------------------------------');
console.log('- 連想配列を配列に変更。 ---------');

const associativeArray = {
	100: 'ひゃく',
	200: '200',
	300: '三百',
	asakuno: 'tomohiro',
	tomohiro: '智博',
};

const array4associative = Object.entries(associativeArray);
console.log(array4associative);
		// "100", "ひゃく"
		// "200", "200"
		// "300", "三百"
		// "asakuno", "tomohiro"
		// "tomohiro", "智博"
console.log(array4associative[0] + '--->' + array4associative[1]);	// 100,ひゃく--->200,200	←☆想像と違う格納(変換)結果。
console.log(array4associative[0][0] + '--->' + array4associative[0][1]);	// 100--->ひゃく	←☆想像通り。

console.log('----------------------------------');
console.log('- 連想配列を配列で加工後に連想配列のまま戻す。 ---------');

const associative4associative = Object.fromEntries(Object.entries(associativeArray));
console.log(associative4associative);
console.log(associative4associative['100']);	// ひゃく
console.log(associative4associative['tomohiro']);	// 智博
console.log(associative4associative.tomohiro);	// 智博

const pattern = /(300|asakuno)/;	// 正規表現。
const associative4associative2pattern = Object.fromEntries(Object.entries(associativeArray).filter(value => pattern.test(value)));
console.log(associative4associative2pattern);
console.log(associative4associative2pattern['300']);	// 三百
console.log(associative4associative2pattern['tomohiro']);	// undefined
console.log(associative4associative2pattern.tomohiro);	// undefined
console.log(associative4associative2pattern['100']);	// undefined
console.log(associative4associative2pattern.asakuno);	// tomohiro


/* vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=javascript noexpandtab: */
