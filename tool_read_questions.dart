import 'dart:io';
import 'dart:convert';

void main() {
  final f = File('lib/data/question.json');
  print('exists: \\${f.existsSync()}');
  final s = f.readAsStringSync();
  print('len: \\${s.length}');
  print(s);
  try {
    final d = jsonDecode(s);
    print('decoded runtimeType: \\${d.runtimeType}');
    print('questions length: \\${(d['questions'] as List).length}');
  } catch (e) {
    print('decode error: \\$e');
  }
}
