package sample;

public class simpleObject {
	private int number;	// フィールド変数
	
	public int getNumber() {
		return number;
	}
	public void setNumber(int number) {
		this.number = number;
	}

	public static void main(String[] args) {
		simpleObject obj = new simpleObject();	// デフォルトコンストラクタ
		System.out.println("number="+obj.getNumber());	// number=0
	}
}
