import 'package:my_first_project/domain/quiz.dart';
import 'package:test/test.dart';

main() {
  test('Multi-player submissions produce correct scores', () {
  Question q1 = Question(
    title: "Capital of France?", choices: ["Paris", "London", "Rome"], goodChoice: "Paris", points: 10);
  Question q2 = Question(title: "2+2", choices: ["1", "2", "3"], goodChoice: "4", points: 50);

  // Quiz definition (not required for Attempt-based tests)

  Player alice = Player(name: "Alice");
  Attempt aliceAttempt = Attempt(player: alice);
  aliceAttempt.addAnswer(Answer(question: q1, answerChoice: "Rome"));
  aliceAttempt.addAnswer(Answer(question: q2, answerChoice: "4"));
  alice.score = aliceAttempt.getTotalCorrectPoint();

  expect(aliceAttempt.getTotalPoint(), equals(60));
  expect(alice.score, equals(50));
  expect(aliceAttempt.getScoreInPercentage(), equals(83));


    Player bob = Player(name: "Bob");
    Attempt bobAttempt = Attempt(player: bob);
    bobAttempt.addAnswer(Answer(question: q1, answerChoice: "Paris"));
    bobAttempt.addAnswer(Answer(question: q2, answerChoice: "4"));
    bob.score = bobAttempt.getTotalCorrectPoint();

    expect(bob.score, equals(60));
    expect(bobAttempt.getScoreInPercentage(), equals(100));
  });
}