import 'package:dart_assignment_wk3/class_definition.dart' as c;
import 'dart:io';

import 'package:dart_assignment_wk3/read_file.dart';

void main() {
  
  c.Score gilDong = c.Score(90);
  gilDong.showInfo();

  print("-" * 20);

  c.StudentScore chulSoo = c.StudentScore("철수", 87);  
  chulSoo.showInfo();

  //print(myFile);
  readFile("students.txt");
  

}

/*void main(List<String> arguments) {

  stdout.write("해당 번호를 입력해주세요.\n\n1. 입력\n\n2. 출력\n\n3. 수정\n\n번호 입력: ");
  String? option = stdin.readLineSync();
  print(option);

}
*/