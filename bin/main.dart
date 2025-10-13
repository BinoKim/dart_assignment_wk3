import 'package:dart_assignment_wk3/class_definition.dart' as c;

import 'dart:io';

import 'package:dart_assignment_wk3/load_file.dart';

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

  List<Map<String, String>> studentList = [];

  // 텍스트파일을 불러와 라인별로 나누고 또 다시 콤마로 나눈 정보 값을 얻는 함수를 호출
  studentList = loadFile("students.txt");

  //print(studentList);

  final file = File('results.txt');

  //while 반복문으로 유저에게 계속 질문
  while (true) {
    stdout.write("어떤 학생의 통계를 확인하시겠습니까? ");
    String? input = stdin.readLineSync();

    if (input == "exit") {
      break;
    }
    print(input); 

    if (input == null) {
      print("이름을 다시 입력해주세요.");
      continue;
    }

    bool found = false;
    String content = '';

    //유저가 입력한 내용을 리스트의 맵의 키값에서 확인한 뒤 매치되면 출력하고 저장함
    for (var nameMap in studentList) {
      if (nameMap.containsKey(input)) {
        content += '이름: $input, 점수: ${nameMap[input]}\n';
        print(content);
        try {
        file.writeAsStringSync(content);
        print("저장이 완료되었습니다.");
        } catch (e) {
          print("저장에 실패했습니다: $e");
        }
        found = true;
        break;
      }
    }

    if (found) break;
    print("잘못된 학생 이름을 입력하셨습니다. 다시 입력해주세요.");

  }


}
