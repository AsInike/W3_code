import 'package:uuid/uuid.dart';

final _uuid = Uuid();

class Player{
  final String name;
  int score;
  Player({String? id, required this.name, this.score = 0}) : id = id ?? _uuid.v4();
  final String id;
}
class Question{
  final String title;
  final List<String> choices;
  final String goodChoice;
  final int points;
  Question({String? id, required this.title, required this.choices, required this.goodChoice, required this.points}) : id = id ?? _uuid.v4();
  final String id;
}

class Answer{
  final String id;
  final Question question;
  final String answerChoice;
  

  Answer({String? id, required this.question, required this.answerChoice}) : id = id ?? _uuid.v4();

  bool isGood(){
    return this.answerChoice == question.goodChoice;
  }
}

class Quiz{
  final String id;
  List<Question> questions;
  Quiz({String? id, required this.questions}) : id = id ?? _uuid.v4();

  int getTotalPossiblePoints() {
    int total = 0;
    for (var q in questions) {
      total += q.points;
    }
    return total;
  }

  Question? getQuestionById(String id) {
    for (var q in questions) {
      if (q.id == id) return q;
    }
    return null;
  }
}

class Attempt {
  final Player player;
  final List<Answer> answers;

  Attempt({required this.player, List<Answer>? answers}) : answers = answers ?? [];

  void addAnswer(Answer answer) => answers.add(answer);

  Answer? getAnswerById(String id) {
    for (var a in answers) {
      if (a.id == id) return a;
    }
    return null;
  }

  int getTotalPoint() {
    int total = 0;
    for (var a in answers) {
      total += a.question.points;
    }
    return total;
  }

  int getTotalCorrectPoint() {
    int total = 0;
    for (var a in answers) {
      if (a.isGood()) total += a.question.points;
    }
    return total;
  }

  int getScoreInPercentage() {
    int total = getTotalPoint();
    if (total == 0) return 0;
    return ((getTotalCorrectPoint() / total) * 100).toInt();
  }
}