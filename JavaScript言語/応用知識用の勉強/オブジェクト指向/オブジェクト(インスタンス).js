"use strict";

console.log("オブジェクト指向の初歩(インスタンス付近)についての勉強");

let asakuno = {
		hello: function() {
			return 'world';
		},
//err		function world() {
//			return 'hello';
//		}
	};
asakuno['tomohiro'] = 'asakunotomohiro';
console.log('asakuno[tomohiro]：' + asakuno['tomohiro']);
console.log('asakuno.tomohiro：' + asakuno.tomohiro);
const aaa = 'tomohiro';
console.log('asakuno[aaa]：' + asakuno[aaa]);	// asakunotomohiro

console.log('asakuno.hello：' + asakuno.hello());	// world

asakuno.world = () => 'hello';
console.log('asakuno.world：' + asakuno.world());	// hello

asakuno.helloWorld = () => {
//		return 'hello' + this.hello();	this.hello is not a function
		return 'hello' + this.hello;	// helloundefined	←☆おかしい。
	}
asakuno.helloWorld2 = function() {
		return 'hello' + this.hello();
	}
console.log('asakuno.helloWorld：' + asakuno.helloWorld());	// helloundefined	←☆無名関数ではthisが意図したとおりに動かない(ファイル内にあるグローバルthisを参照する)。
console.log('asakuno.helloWorld2：' + asakuno.helloWorld2());	// helloworld

console.log('----------------------------------');

asakuno = [
		"asakuno101", "asakuno102", "tomohiro101", "asakuno101", "tomohiro102", "tomohiro102", "asakuno101",
	];
let tomohiro = asakuno.reduce((a, b) => {
							a[b] = (a[b] || 0 ) + 1;
							return a;
				}, {});
console.log('連想配列の名前カウント：' + tomohiro);	// [object Object]
console.log('連想配列の名前カウント：' + JSON.stringify(tomohiro));	// {"asakuno101":3,"asakuno102":1,"tomohiro101":1,"tomohiro102":2}

for (const key in tomohiro) {
	console.log(`${key}: ${tomohiro[key]}`);
		// asakuno101: 3
		// asakuno102: 1
		// tomohiro101: 1
		// tomohiro102: 2
}

console.log('----------------------------------');

function asakuno_func() {	// 通常のオブジェクト指向用関数は、先頭を大文字にする。
//	console.log('asakunoオブジェクト指向');
	this.say = 'asakunoオブジェクト指向';
}

//err	asakuno_func();	// asakunoオブジェクト指向無関係で呼び出す。

const func_ObjOrient_asakuno = new asakuno_func;	// インスタンス生成。
console.log(func_ObjOrient_asakuno);	// Object {  }	←☆これが出力される？
console.log(func_ObjOrient_asakuno.say);	// asakunoオブジェクト指向

console.log('--- 以下、オブジェクト生成(メモリの無駄遣い) ---');

function WASTEMoney(arg) {
	this.arg = arg;
	this.say = function() {	// ←☆これがまるごと生成される。
			return 'オブジェクト生成：' + this.arg;
		}
}
const lost1Money = new WASTEMoney('メモリ無駄使い1');
const lost2Money = new WASTEMoney('メモリ無駄使い2');

console.log(lost1Money.say());	// オブジェクト生成：メモリ無駄使い1
console.log(lost2Money.say());	// オブジェクト生成：メモリ無駄使い2

console.log('--- 以下、オブジェクト生成(改善：prototype利用) ---');
function SAVINGMoney(arg) {
	this.arg = arg;
	}
SAVINGMoney.prototype.say = function() {	// ←☆オブジェクトがいくつ生成されようが、これ1つだけの宣言。
		return 'オブジェクト生成：' + this.arg;
	}
const retention1Money = new SAVINGMoney('メモリ節約1');
const retention2Money = new SAVINGMoney('メモリ節約2');

console.log(retention1Money.say());	// オブジェクト生成：メモリ節約1
console.log(retention2Money.say());	// オブジェクト生成：メモリ節約2

const retention3Money = new SAVINGMoney('メモリ節約3');
//retention3Money.say = () => '書き換え：' + this.org
retention3Money.say = function () {
		return '書き換え：' + this.org;
	}
console.log(retention3Money.say());	// 書き換え：undefined

console.log( retention3Money.__proto__ === SAVINGMoney.prototype );	// true


console.log('--- 以下、オブジェクトとは。 ---');

function TESTObjectFunct() {}
//function Object() {}
const TESTObjectVariable = {};
console.log( TESTObjectVariable.__proto__ === TESTObjectFunct.prototype );	// false	←☆予想と違う(trueが返ると思っていた)。
//console.log( TESTObjectVariable.__proto__ === Object.prototype );	// false	←☆予想と違う(trueが返ると思っていた)。

const TESTObjectConst = new Object;	// 	←☆上記のObjectをコメントアウトしている場合に限り、trueが返る。
console.log( TESTObjectVariable.__proto__ === TESTObjectConst.__proto__ );	// true


console.log('--- 以下、最近のオブジェクトの継承とは。 ---');

class asakunoClass {
	// 親クラス
	constructor(arg) {
		this._helloWorld = (arg || 'オブジェクト指向');
	}
	name() {
		return '私の名前はasakuno classだ。';
	}
	say() {
		return '私は(' + this._helloWorld + 'について)発言する。';
	}
}

class tomohiroClass extends asakunoClass {
	constructor() {
		super();
	}
	say() {
		return 'asakunotomohiroは発言する。';
	}
}

const asakunoInstance = new tomohiroClass;

console.log(asakunoInstance.name() );	// 私の名前はasakuno classだ。
console.log(asakunoInstance.say() );	// asakunotomohiroは発言する。

const asakunoTestInstance = new asakunoClass;
console.log(asakunoTestInstance.say() );	// 私は(オブジェクト指向について)発言する。

const asakunoTestArgIns = new asakunoClass('"引数を渡した"');	// 私は("引数を渡した"について)発言する。
console.log(asakunoTestArgIns.say() );	// 

console.log('--- 以下、遺物のオブジェクトの継承とは。 ---');
// 以下、目次。
//	* constructor
//		prototypeオブジェクトに存在する。
//	* call
//	* Object.create()

//	* 以下、constructor
//	const TESTObjectVariable = {};	←☆上記で宣言済み
console.log('const TESTObjectVariable = {};	←☆上記で宣言済み');
console.log( TESTObjectVariable.hasOwnProperty('constructor') );	// false
console.log( TESTObjectVariable.__proto__.hasOwnProperty('constructor') );	// true
console.log( TESTObjectVariable.constructor );	// function Object()〜〜〜子供にずっと続く〜〜〜

//	* 以下、call
//		子コンストラクタ関数が親コンストラクタ関数のコンストラクタを実行するときにcallを利用する。
function callFunctionParent() {
	return this.asakuno;
}
const bullshit = {
	asakuno: '朝来野'
}
const tomohiro_bullshit = {
	asakuno: '智博'
}
console.log(callFunctionParent.call(bullshit));	// 朝来野
console.log(callFunctionParent.call(tomohiro_bullshit));	// 智博

function callFunctionParent2( arg ) {
	return this.asakuno + '：' + arg;
}
const bullshit2 = {
	asakuno: '朝来野'
}
console.log(callFunctionParent2.call(bullshit2, 'tomohiro'));	// 朝来野：tomohiro

//	* 以下、Object.create()
const testCallFunctionChild = Object.create( callFunctionParent.prototype );

console.log( testCallFunctionChild.__proto__ === callFunctionParent.prototype );	// true

console.log('- 改 ---');
function callFunctionParentKai() {
	const kaiRet = this?.asakuno + 'asakuno';
	return kaiRet;
}
const bullshitKai = {
	asakuno: '朝来野',
	tomohiro: '智博',
}
console.log(callFunctionParentKai());	// undefinedasakuno
console.log(callFunctionParentKai.call(bullshitKai));	// 朝来野asakuno

function callFunctionParent2Kai( ...arg ) {
	let ret = '';
	for( const str of arg ) {
		ret += this.asakuno + str;
	}
	return ret;
}
const bullshit2Kai = {
	asakuno: '朝来野',
}
console.log(callFunctionParent2Kai.call(bullshit2Kai, 't', 'o', 'm', 'o', '|h', 'i', 'r', 'o'));	// 朝来野t朝来野o朝来野m朝来野o朝来野|h朝来野i朝来野r朝来野o

console.log('----------------------------------');
console.log('- 以下、プロトタイプ継承 ---------');

function asakunoParent(name = 'tomohiro', sur = 'asakuno') {
	// 親のコンストラクタ。
//	constructor(){
		this._name = name;
		this._sur = sur;
//	}
//	return '親';
}

asakunoParent.prototype.hello = function() {
		return 'hello ' + this._name;
	}

function asakunoChild(name, sur) {
	// 子のコンストラクタ。
	asakunoParent.call(this, name, sur);
//	say() {
//		this._name + this._sur;
//	}
//	return '子';
}

asakunoChild.prototype = Object.create(asakunoParent.prototype);
asakunoChild.prototype.constructor = asakunoChild;

//asakunoParent.prototype.hello = function() {
//		return 'hello ' + this._name;
//	}

asakunoChild.prototype.say = function() {
//asakunoParent.prototype.say = function() {
		return this._name + this._sur;
//		return '仮の返却値';
	};

const asakunoObjectChild = new asakunoChild('朝来野', '智博');
console.log('asakunoObjectChild.say()' + asakunoObjectChild.say());	// 朝来野智博
console.log('asakunoChild.prototype.say()' + asakunoChild.prototype.say());	// NaN
console.log('asakunoObjectChild.hello()' + asakunoObjectChild.hello());	// hello 朝来野



console.log('----------------------------------');
console.log('- 以下、連想配列のグループ化。 ---');

class Family{
	constructor(name, sur) {
		this._name = name;
		this._sur = sur;
	}
}

const family = [
		new Family('マッキー・プルート', 'ケラ'),
		new Family('リッキー・ネプチューン', 'ケラ'),
		new Family('メモリー', 'ケラ'),
	];

console.log(family);

const brothers = family.reduce((group, oneObj) => {
		if( !group[oneObj._sur] ) {
			group[oneObj._sur] = [];
		}
		group[oneObj._sur].push(oneObj);
		return group;
	}, {});

for( const sur in brothers ) {
	console.log('名字：' + sur);
	for( const name of brothers[sur] ) {
		console.log('名前：' + name._name);
	}
}
//	名字：ケラ
//	名前：マッキー・プルート オブジェクト
//	名前：リッキー・ネプチューン オブジェクト
//	名前：メモリー


/* vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=javascript noexpandtab: */
