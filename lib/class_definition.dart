// 스코어 클래스를 구축하고 받는 점수를 출력하는 메서드도 만든다.
class Score {
  int score;
  Score (this.score);
  
  void showInfo() => print("점수: $score");
  
}

// 부모 클래스를 상속받아 추가 생성자와 함께 새로운 메서드를 만든다.
// 메서드는 오버라이드한 뒤 추가 프리트문을 넣음.
// 부모 메서드의 기능도 출력 되게 함. 
class StudentScore extends Score {
  String name;

  StudentScore(this.name, super.score);

  @override
  void showInfo() {
    super.showInfo();
    print("이름: $name, 점수: $score");
  }

}

