import 'dart:io';
import 'dart:convert';
import '../domain/quiz.dart';

class QuizFileProvider {
  final File file;

  QuizFileProvider({String path = 'data/submissions.json'}) : file = File(path);

  Future<void> _ensureFile() async {
    if (!await file.exists()) {
      await file.create(recursive: true);
      await file.writeAsString(jsonEncode({'submissions': []}));
    }
  }

  Future<List<Map<String, dynamic>>> readSubmissions() async {
    await _ensureFile();
    final contents = await file.readAsString();
    if (contents.trim().isEmpty) return [];
    final decoded = jsonDecode(contents);
    if (decoded is Map && decoded['submissions'] is List) {
      return List<Map<String, dynamic>>.from(decoded['submissions']);
    }
    return [];
  }
  //read from question.json
  Future<List<Question>> readQuestions() async {
    final qFile = File('data/question.json');
    if (!await qFile.exists()) return [];
    final contents = await qFile.readAsString();
    if (contents.trim().isEmpty) return [];
    final decoded = jsonDecode(contents);
    if (decoded is Map && decoded['questions'] is List) {
      final list = List<Map<String, dynamic>>.from(decoded['questions']);
      return list.map((m) {
        return Question(
          id: m['id'],
          title: m['title'],
          choices: List<String>.from(m['choices'] ?? []),
          goodChoice: m['goodChoice'],
          points: m['points'] ?? 0,
        );
      }).toList();
    }
    return [];
  }

  Future<void> addAttempt(Attempt attempt) async {
    final submissions = await readSubmissions();
    submissions.add(_attemptToMap(attempt));
    await file.writeAsString(
        JsonEncoder.withIndent('  ').convert({'submissions': submissions}));
  }

  Map<String, dynamic> _attemptToMap(Attempt a) {
    return {
      'player': {
        'id': a.player.id,
        'name': a.player.name,
      },
      'answers': a.answers.map((ans) {
        return {
          'id': ans.id,
          'questionId': ans.question.id,
          'answerChoice': ans.answerChoice,
        };
      }).toList(),
    };
  }
}
