import 'dart:io';

// 스코어 클래스를 구축하고 받는 점수를 출력하는 메서드도 만든다.
class Score {
  int score;

  Score (this.score);
  
  void showInfo() => print("점수: $score");
  
}

class StudentScore extends Score {
  String name;

  StudentScore(this.name, super.score);

  @override
  void showInfo() {
    super.showInfo();
    print("이름: $name, 점수: $score");
  }

}

