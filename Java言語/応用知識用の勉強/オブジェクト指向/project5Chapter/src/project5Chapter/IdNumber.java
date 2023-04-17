package project5Chapter;

public class IdNumber {
	// 4章のクラスを使い回し。
	private int number;	// 番号
	public IdNumber(int number) {
		//	変数名が同名になっているため、フィールド変数に"this"をつける。
		this.number = number;
	}

	public int getNumber() {
		return number;
	}

	public void setNumber() {
		this.number++;
	}

	@Override
	public String toString() {
		return "[" + number + "]";
	}
}
