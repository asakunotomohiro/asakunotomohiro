package sample;

public class ExecMember {

	public static void main(String[] args) {
		IdNumber id = new IdNumber(100);
		Member m1 = new Member(
						id,
						"一番"
					);
		System.out.println(m1);	// Member [id=[100], name=一番]
		id.setNumber(202);	// 値の変更(不可)。
		System.out.println(m1);	// Member [id=[100], name=一番]
	}
}
