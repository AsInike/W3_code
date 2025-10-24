import 'dart:io';

import '../domain/quiz.dart';

class QuizConsole {
  Quiz quiz;
  List<int> scores;
  List<Player> players;
  List<Attempt> attempts;

  final void Function(Attempt attempt)? onAttemptCompleted;

  QuizConsole(
      {required this.quiz, List<Player>? players, this.onAttemptCompleted})
      : scores = [],
        players = players ?? [],
        attempts = [];

  List<Attempt> getAttempts() => attempts;

  void startQuiz() {
    print('--- Welcome to the Quiz ---\n');

    if (quiz.questions.isEmpty) {
      print(
          'No questions available. Please add questions to lib/data/question.json');
      return;
    }

    while (true) {
      stdout.write('Your name : ');
      String? nameInput = stdin.readLineSync();
      if (nameInput == null || nameInput.isEmpty) {
        print("--- Exiting the quiz ---");
        break;
      }

      Player player = Player(name: nameInput);
      players.add(player);

      Attempt attempt = Attempt(player: player);
      attempts.add(attempt);

      for (var question in quiz.questions) {
        print('\nQuestion: ${question.title}\t(${question.points} points)');
        final buf = StringBuffer('[');
        for (var i = 0; i < question.choices.length; i++) {
          if (i > 0) buf.write(', ');
          buf.write(question.choices[i]);
        }
        buf.write(']');
        print(buf.toString());
        stdout.write('Your answer: ');
        String? userInput = stdin.readLineSync();

        if (userInput != null && userInput.isNotEmpty) {
          userInput = userInput.trim();
          String chosen;
          final idx = int.tryParse(userInput);
          if (idx != null && idx >= 1 && idx <= question.choices.length) {
            chosen = question.choices[idx - 1];
          } else {
            chosen = userInput;
          }

          Answer answer = Answer(question: question, answerChoice: chosen);
          attempt.addAnswer(answer);
        } else {
          print('No answer entered. Skipping question.');
        }
      }

      int percentageScore = attempt.getScoreInPercentage();
      int rawScore = attempt.getTotalCorrectPoint();
      player.score = rawScore;
      scores.add(player.score);

      print(
          '${player.name}, your score in percentage : $percentageScore % correct');
      print('${player.name}, your score in points : $rawScore');
      for (var p in players) {
        print('Player: ${p.name}\tScore: ${p.score}');
      }
      try {
        if (onAttemptCompleted != null) onAttemptCompleted!(attempt);
      } catch (e) {}
    }
  }
}
