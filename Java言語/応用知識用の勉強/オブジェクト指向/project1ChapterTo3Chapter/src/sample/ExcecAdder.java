package sample;

public class ExcecAdder {

	public static void main(String[] args) {
		Adder adder = new Adder(101);	// インスタンス生成
		adder.add();	// インクリメント
		adder.add();	// 	同上。
		System.out.println("number=" + adder.getNumber());	//	number=103
	}
}
