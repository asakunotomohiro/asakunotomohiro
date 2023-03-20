import javax.swing.*;

class guiHelloWorld {
	public static void main(String[] args){
		JFrame frame = new JFrame ( "GUI版 Hello World." );

		System.out.print("Javaバージョン：");
		System.out.println(System.getProperty("java.version"));

		System.out.print("OS名：");
		System.out.println(System.getProperty("os.name"));

		frame.setSize( 400, 300 );	// ウィンドウの大きさ
		frame.setVisible( true );	// ウィンドウの可視化

	}
}

// vim: set ts=4 sts=4 sw=4 tw=0 ff=unix fenc=utf-8 ft=java noexpandtab:
