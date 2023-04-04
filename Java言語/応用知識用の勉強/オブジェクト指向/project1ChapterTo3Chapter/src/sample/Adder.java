package sample;

public class Adder {
	/* 
	 * staticAdderクラスのオブジェクト版
	 */

	private int number;	// フィールド変数

	public Adder( int number) {	// コンストラクタ
		this.number = number;
	}

	public void add() {
		number++;
	}
	
	public int getNumber() {	// ゲッターメソッド
		return number;
	}
	
	public void setNumber(int number) {	// セッターメソッド
		this.number = number;
	}
}
