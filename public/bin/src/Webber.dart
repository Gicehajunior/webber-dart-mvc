import 'dart:io';
import 'package:path/path.dart' as p;

class Webber {
	void buildProject() {
		print('Compiling Dart to JS...');

		final rootPath = Directory.current.path;

		var result = Process.runSync(
			'dart',
			['compile', 'js', p.join(rootPath, 'index.dart'), '-o', p.join(rootPath, 'public/assets/js/index.dart.js')],
			runInShell: true, // Important on Windows
		);

		print(result.stdout);
		if (result.exitCode != 0) {
			print('Error: ${result.stderr}');
		} else {
			print('Compilation complete!');
		}
	}
}