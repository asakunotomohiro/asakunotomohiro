package sample;

public class AdderEx {
	// インスタンスメンバは、メモリ上に存在していないため、実行とは無関係。
	private int number;
	
	public AdderEx( int number ) {
		this.number = number;
	}
	public void add() {
		number++;
	}
	public int getNumber() {
		return number;
	}
	public void setNumber( int number ) {
		this.number = number;
	}
	
	public static void main(String[] args) {
		// スタティックメンバだけがJVMによりメモリにコピーされる。
		AdderEx adder = new AdderEx(100);
		adder.add();
		adder.add();
		System.out.println("number=" + adder.getNumber());	// number=102
	}
}
