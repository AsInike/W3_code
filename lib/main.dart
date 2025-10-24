 
import 'package:uuid/uuid.dart';
import 'domain/quiz.dart';
import 'ui/quiz_console.dart';
import 'data/quiz_file_provider.dart';
Future<void> main() async {
  final provider = QuizFileProvider();
  final questions = await provider.readQuestions();
  final quiz = Quiz(id: Uuid().v4(), questions: questions);

  final console = QuizConsole(
    quiz: quiz,
    onAttemptCompleted: (attempt) async {
      try {
        await provider.addAttempt(attempt);
      } catch (e) {
        print('Failed to save: $e');
      }
    },
  );

  console.startQuiz();
}
