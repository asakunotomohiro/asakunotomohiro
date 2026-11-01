import javax.swing.*;
import java.awt.*;	// Toolkit用のインポート。

//class maximized最大化jframe {
public class maximized最大化jframe extends JFrame {
	private static final long serialVersionUID = 1L;	// 「WindowEventとWindowListener.java|3 error| 警告:[serial] 直列化可能なクラスWindowEventとWindowListenerには、serialVersionUIDが定義されていません」への対策。

	public static void main(String[] args){
		JFrame frame = new JFrame ( "GUI maximized最大化jframe" );

		frame.setDefaultCloseOperation( JFrame.EXIT_ON_CLOSE );	// 即終了引数の処理。

		//frame.setExtendedState( JFrame.MAXIMIZED_HORIZ );	// 水平方向に最大化。	←☆macでは無効？
		//frame.setExtendedState( JFrame.MAXIMIZED_VERT );	// 垂直方向に最大化。	←☆macでは無効？
		//frame.setExtendedState( JFrame.MAXIMIZED_BOTH );	// 全方向に最大化。
		//frame.setExtendedState( JFrame.NORMAL );	// 通常(デフォルト)。
		//frame.setExtendedState( JFrame.ICONIFIED );	// アイコン化。	←☆大きさが変わるわけではない。
		//失敗	frame.setExtendedState( JFrame.ICONIFIED | JFrame.MAXIMIZED_BOTH );	// 最大化とアイコン化など併用できないようだ。

		boolean maxframeHoriz = Toolkit.getDefaultToolkit().isFrameStateSupported( JFrame.MAXIMIZED_HORIZ );
		boolean maxframeVert = Toolkit.getDefaultToolkit().isFrameStateSupported( JFrame.MAXIMIZED_VERT );
		boolean maxframeBoth = Toolkit.getDefaultToolkit().isFrameStateSupported( JFrame.MAXIMIZED_BOTH );
		if( maxframeHoriz == true ) {
			System.out.println("水平方向に最大化はサポートあり。");
			frame.setExtendedState( JFrame.MAXIMIZED_HORIZ );
		}
		else if( maxframeVert == true ) {
			System.out.println("垂直方向に最大化はサポートあり。");
			frame.setExtendedState( JFrame.MAXIMIZED_VERT );
		}
		else if( maxframeBoth == true ) {
			System.out.println("画面全体に最大化はサポートあり。");
			frame.setExtendedState( JFrame.MAXIMIZED_BOTH );
		}
		else{
			System.out.println("不明なエラー。");
		}

		frame.setSize( 400, 300 );	// ウィンドウの大きさ
		frame.setVisible( true );	// ウィンドウの可視化

	}
}

// vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=java noexpandtab:
