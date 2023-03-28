package sample;

public class staticAdder {
	private static int number;	// フィールド変数	←☆フィールド変数にはstaticを付けないはずなのに？
			// ※staticが付かない場合、このプログラムは動かない。

	public static void add() {
		number++;
	}

	public static void main(String[] args) {
		number = 100;
		add();
		add();
		System.out.println("number=" + number);	// number=102
	}
}
