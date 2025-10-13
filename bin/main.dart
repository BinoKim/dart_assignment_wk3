import 'package:dart_assignment_wk3/class_definition.dart' as c;
import 'package:dart_assignment_wk3/read_file.dart' as r;
import 'dart:io';

import 'package:dart_assignment_wk3/read_file.dart';

void main() {
  
  print("-" * 50);

// 길동이라는 스코어 객체를 만든 후 90이라는 정수를 넣어 해당 메서드 호출
  c.Score gilDong = c.Score(90);
  gilDong.showInfo();

  print("-" * 50);

// 철수라는 스튜던트스코어 객체를 만든 후 생성자에 맞게 문자열과 정수를 넣고 해당 메서드 호출
  c.StudentScore chulSoo = c.StudentScore("철수", 87);  
  chulSoo.showInfo();

  print("-" * 50);

  // 텍스트파일을 불러와 라인별로 나누고 또 다시 콤마로 나눈 정보 값을 얻는 함수를 호출
  loadFile("students.txt");
  
  print("-" * 50);
  
  stdout.write("어떤 학생의 통계를 확인하시겠습니까? ");
  String? option = stdin.readLineSync();
  print(option);
  //for (int i = 0; i < r.)

}

/*void main(List<String> arguments) {

  stdout.write("해당 번호를 입력해주세요.\n\n1. 입력\n\n2. 출력\n\n3. 수정\n\n번호 입력: ");
  String? option = stdin.readLineSync();
  print(option);

}
*/