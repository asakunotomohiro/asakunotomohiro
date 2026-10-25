import java.awt.*;
import java.awt.event.*;
import javax.swing.*;


public class ルックフィール extends JFrame {
	private static final long serialVersionUID = 1L;	// 「WindowEventとWindowListener.java|3 error| 警告:[serial] 直列化可能なクラスWindowEventとWindowListenerには、serialVersionUIDが定義されていません」への対策。

	public static void main(String[] args){
		System.out.println("CrossPlatform Look&Feel = " + UIManager.getCrossPlatformLookAndFeelClassName());	// デフォルトのルックアンドフィールのクラス名を得る。
		System.out.println("System Look&Feel        = " + UIManager.getSystemLookAndFeelClassName());	// ネイティブプラットフォーム用のルックアンドフィールのクラス名を得る。

		System.out.println("------------------------------");
		UIManager.LookAndFeelInfo[] lafs = UIManager.getInstalledLookAndFeels();	// Swingでサポートしているルックアンドフィールのセット一覧を得る。

		System.out.println("------------------------------");
		System.out.println(lafs.length);

		System.out.println("------------------------------");
		for( int ii = 0; ii < lafs.length; ii++ ) {
			System.out.println(lafs[ii].getName() + "\t" + lafs[ii].getClassName() );
		}
	}

	/**
	 *	以下、出力結果。
	 *		CrossPlatform Look&Feel = javax.swing.plaf.metal.MetalLookAndFeel
	 *		System Look&Feel        = com.apple.laf.AquaLookAndFeel
	 *		------------------------------
	 *	←☆Swingでサポートしているのがない？
	 *		------------------------------
	 *		4
	 *		------------------------------
	 *		Metal	javax.swing.plaf.metal.MetalLookAndFeel
	 *		Nimbus	javax.swing.plaf.nimbus.NimbusLookAndFeel
	 *		CDE/Motif	com.sun.java.swing.plaf.motif.MotifLookAndFeel
	 *		Mac OS X	com.apple.laf.AquaLookAndFeel
	 **/
}

// vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=java noexpandtab:
