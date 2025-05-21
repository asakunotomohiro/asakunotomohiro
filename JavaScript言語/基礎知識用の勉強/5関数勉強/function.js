"use strict";


// ダイアログ出力。
console.log("基礎知識5種類の勉強のうち、関数。");

/*
 * 以下、配列宣言。
 */
const asakuno = [ 20220224, 'asakuno', 100005983062102, ];

/*
 * 以下、関数。
 */
function _say() {
	// 引数無し-戻り値無し。
	console.log("関数内から出力。");
}
_say();

function _insay(arg) {
	// 引数あり-戻り値無し。
	console.log("関数内から出力(" + arg + ")。");
}
_insay('引数');

function _sayret() {
	// 引数なし-戻り値あり。
	const func = 20220224;
	console.log("関数内から出力。");	// 関数内から出力。

	return func;
}
let ret = _sayret();
console.log("戻り値出力(" + ret + ")。");	// 戻り値出力(20220224)。

function _insayret(arg) {
	// 引数あり-戻り値あり。
	const func = 20220224;
	console.log("関数内から出力(引数：" + arg + ", 戻り値：" + func + ")。");	// 関数内から出力(引数：asakuno, 戻り値：20220224)。

	return func;
}
ret = _insayret('asakuno');
//console.log("戻り値出力(" + ret + ")。");	// 戻り値出力(20220224)。

function _argtest(arg) {
	const func = 20220224;
	console.log("関数内から出力(引数：" + arg + ", 戻り値：" + func + ")。");	// 関数内から出力(引数：asakuno, 戻り値：20220224)。
	console.log("受け取った引き数値：" + arguments[0]);			// asakuno
	console.log("受け取っていない引き数値：" + arguments[1]);	// 朝来野智博
	console.log("存在しない引き数値：" + arguments[2]);			// undefined

	return func;
}
_argtest('asakuno', '朝来野智博');
//console.log("関数内の変数を関数が出呼び出す(" + func + ")。");	Uncaught ReferenceError: func is not defined


{
let testLet;	// ローカル変数。
var testVar;	// グローバル変数。
	testLet = 20220224;
	testVar = 'asakuno';
}
//console.log("関数内の変数を関数が出呼び出すtestLet(" + testLet + ")---testVar(" + testVar + ")。");	// testLetが原因でエラーにあんる(宣言されていないとのこと)。
console.log("関数内の変数を関数が出呼び出すtestVar(" + testVar + ")。");	// 関数内の変数を関数が出呼び出すtestVar(asakuno)。

console.log('----------------------------------');
console.log('- 以下、関数オブジェクト。 -------');

function testFuncObj(arg = 'testFuncObj') {
	console.log('testFuncObj(' + arg + ')');
}
console.log(typeof testFuncObj);	// function

const valueFuncTest = function(arg = 'valueFuncTest') {
	console.log('valueFuncTest(' + arg + ')');
}
console.log(typeof valueFuncTest);	// function
console.log(typeof valueFuncTest());	// 	←☆関数実行後にtypeofが動くようで、undefinedの出力結果が得られた。

console.log(testFuncObj instanceof Function);	// true
console.log(valueFuncTest instanceof Function);	// true
console.log(valueFuncTest() instanceof Function);	// 	←☆関数実行後に判定するようで、falseの出力結果が得られた。

console.log(Object.getPrototypeOf(testFuncObj) === Function.prototype);	// true
console.log(Object.getPrototypeOf(valueFuncTest) === Function.prototype);	// true

console.log(testFuncObj instanceof Object);	// true
console.log(valueFuncTest instanceof Object);	// true
console.log(Object.getPrototypeOf(Function.prototype) === Object.prototype);	// true

console.log('- 以下、関数オブジェクト生成。 ---');

function testFuncObj1(arg = 'testFuncObj') {
	console.log('testFuncObj(' + arg + ')');
	function testFuncObj1(arg = 'testFuncObj1') {
		console.log('testFuncObj1(' + arg + ')');
	}
	return testFuncObj1;
}
const testFuncObj1_1 = testFuncObj1();
const testFuncObj1_2 = testFuncObj1();
console.log(testFuncObj1_1 === testFuncObj1_2);	// false

const valueFuncTest1 = function(arg = 'valueFuncTest') {
	console.log('valueFuncTest(' + arg + ')');
	function testFuncObj1(arg = 'testFuncObj1') {
		console.log('testFuncObj1(' + arg + ')');
	}
	return testFuncObj1;
}
const valueFuncTest1_1 = valueFuncTest1();
const valueFuncTest1_2 = valueFuncTest1();
console.log(valueFuncTest1_1 === valueFuncTest1_2);	// false




console.log('----------------------------------');

function asakunoFunc1() {
	let count = 0;
	return function() {
			return ++count;
		};
}
const countFunc1 = asakunoFunc1();	// const変数なのは、ユーザ操作で変更されないため(関数の戻り値は存在しない)。
console.log('カウント(クロージャ)関数呼び出し：' + countFunc1());	// 1
countFunc1();														// 2
console.log('カウント(クロージャ)関数呼び出し：' + countFunc1());	// 3

function asakunoFunc2() {
	let count = 0;
	return {function() {
			return ++count;
		}};
}
const countFunc2 = asakunoFunc2();
//console.log('カウント(notクロージャ)関数呼び出し：' + countFunc2());	Uncaught TypeError: countFunc2 is not a function
console.log('カウント(notクロージャ)関数呼び出し：' + countFunc2);	// [object Object]


console.log('----------------------------------');
console.log('- 以下、関数の隠蔽。 -------------');

setTimeout(() => {
//testTimeout(() => {
	console.log('完了');	// 思いつきで実装しただけで、隠蔽には無関係。
}, 3000);

const asakunoSpace = (function() {
	let privateII = 0;	// 隠蔽変数。
	let private_Value = 'test';	// 隠蔽変数。

	function private_func(arg) {	// 隠蔽関数。
		privateII++;
		private_Value += '<' + arg + '>';
		private_Value += privateII;
		console.log(private_Value);
	}

	function public_func(arg) {	// 公開関数。
		private_func(arg);
	}

	return {
		public_func,
	};
})();
asakunoSpace.public_func();				// test<undefined>1
asakunoSpace.public_func('tomohiro');	// test<undefined>1<tomohiro>2
asakunoSpace.public_func();				// test<undefined>1<tomohiro>2<undefined>3

console.log('- 以下、変数の隠蔽(メモ化)。 -------------');
//const asakunoSpaceValue = (function() {
//	let privateII = 0;	// 隠蔽変数。
//	let publicValue = 'test';	// 隠蔽変数。
//
//	function private_func(arg) {	// 隠蔽関数。
//		privateII++;
//		publicValue += '<' + arg + '>';
//		publicValue += privateII;
//		console.log(publicValue);
//	}
//
//	function public_func(arg) {	// 公開関数。
//		private_func(arg);
//	}
//
////	return () => {
////		return publicValue;
////	};
//	return publicValue;
//})();
//console.log('asakunoSpaceValue：' + asakunoSpaceValue);		// 
function asakunoSpaceValue() {
	const cache = {};

	return function(arg) {
		if (arg in cache) {
			console.log('キャッシュ値：' + cache[arg]);
			return cache[arg];
		} else {
			const result = arg * arg;	// 新規に作成する例
			cache[arg] = result;
			console.log('新規値：' + cache[arg]);
			return cache[arg];
		}
	};
}
const tomohiroCached = asakunoSpaceValue();

tomohiroCached(3);	// 新規値：9
tomohiroCached(3);	// キャッシュ値：9


console.log('----------------------------------');

let str20231224 = "apple banana cherry";

let result20231224 = str20231224.replace(/(\w)/g, function(matchedString, captureGroup) {
	console.log("Matched String:", matchedString);   // 一致した部分全体
	console.log("Capture Group:", captureGroup);    // キャプチャグループの中身
	return "fruit";
});

console.log(result20231224);	// fruitfruitfruitfruitfruit fruitfruitfruitfruitfruitfruit fruitfruitfruitfruitfruitfruit

str20231224 = "apple banana cherry";
result20231224 = str20231224.replace(/(\w)/g, function(_, captureGroup) {
//	console.log("Matched String:", matchedString);   // 一致した部分全体
	console.log("Capture Group:", captureGroup);    // キャプチャグループの中身
	return "fruit";
});

console.log(result20231224);	// fruitfruitfruitfruitfruit fruitfruitfruitfruitfruitfruit fruitfruitfruitfruitfruitfruit

str20231224 = "apple banana cherry";
result20231224 = str20231224.replace(/\w/g, function(_, captureGroup) {
//	console.log("Matched String:", matchedString);   // 一致した部分全体
	console.log("Capture Group:", captureGroup);    // キャプチャグループの中身
	return "fruit";
});

console.log(result20231224);	// fruitfruitfruitfruitfruit fruitfruitfruitfruitfruitfruit fruitfruitfruitfruitfruitfruit

str20231224 = "apple banana cherry";
result20231224 = str20231224.replace(/\w/g, 'fruit');

console.log(result20231224);	// fruitfruitfruitfruitfruit fruitfruitfruitfruitfruitfruit fruitfruitfruitfruitfruitfruit
console.log('----------------------------------');


function TESTFUNC(...arg) {
//	console.log('test', arg);
//	console.log('test', arg[0]);
	console.log('test', arg.shift());
}

function TESTFUNC2(...arg) {
	console.log('test2：' + arg.shift());
}

function callTestFunc(...arg) {
	const func = arg.shift();
	if( func === TESTFUNC ) {
		func(...arg);
//		func(arg.shift());
	}
	else if( func === TESTFUNC2 ) {
		func(...arg);
	}
}

const combinationsTEST = new Map([
	['func1', [TESTFUNC,  '引数1']],
	['func2', [TESTFUNC2, '引数2']],
]);


function testCallFunc() {
//	const testArray = [TESTFUNC, '引数']; // TESETFUNC() -> TESTFUNC
//	callTestFunc(...testArray);
	callTestFunc(combinationsTEST.get('func1'));
//	const testArray2 = [TESTFUNC2, '引数2'];
//	callTestFunc(...testArray2);
	callTestFunc(combinationsTEST.get('func2'));
}

testCallFunc();


/* vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=javascript noexpandtab: */
