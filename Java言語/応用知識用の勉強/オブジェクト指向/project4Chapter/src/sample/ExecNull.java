package sample;

public class ExecNull {

	public static void main(String[] args) {
		//IdNumber n1 = null;
		//n1.setNumber(100);	Null pointer access: The variable n1 can only be null at this location

		//IdNumber n1;
		//n1.setNumber(100);

		int asakuno[] = new int[10];
		System.out.println(asakuno[0]);	// 0	// ゼロクリアされている。
		System.out.println(asakuno);	// [I@251a69d7

		int tomohiro[] = new int[10];
		System.out.println(tomohiro[0]);	// 0	ゼロクリアされている。
		System.out.println(tomohiro);		//  [I@7344699f
	}

}
