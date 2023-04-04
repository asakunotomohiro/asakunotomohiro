package sample;

public final class Member {
	private final IdNumber id;	// イミュータブルではないクラスのインスタンス。
	private final String name;
	
	public Member(IdNumber id, String name) {
		//	変数名が同名になっているため、フィールド変数に"this"をつける。
		this.id = id;
		this.name = name;
	}

	@Override	/* アノテーション。	*/
	public String toString() {
		/*	このメソッドは、Eclipseの自動生成を使う。	*/
		return "Member [id=" + id + ", name=" + name + "]";
	}
}
