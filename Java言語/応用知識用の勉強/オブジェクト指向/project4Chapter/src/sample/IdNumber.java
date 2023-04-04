package sample;

public class IdNumber {
	private int number;	// 番号
	public IdNumber(int number) {
		//	変数名が同名になっているため、フィールド変数に"this"をつける。
		this.number = number;
	}

	public int getNumber() {
		return number;
	}

	public void setNumber(int number) {
		this.number = number;
	}

	@Override
	public String toString() {
//		return "IdNumber [number=" + number + "]";
		return "[" + number + "]";
	}
}