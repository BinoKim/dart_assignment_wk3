import 'package:dart_assignment_wk3/classDefinition.dart' as dart_assignment_wk3;
import 'dart:io';

void main() {
  
  dart_assignment_wk3.Score gilDong = dart_assignment_wk3.Score(90);
  gilDong.showInfo();

  print("-" * 20);

  dart_assignment_wk3.StudentScore chulSoo = dart_assignment_wk3.StudentScore("철수", 87);  
  chulSoo.showInfo();
}

/*void main(List<String> arguments) {

  stdout.write("해당 번호를 입력해주세요.\n\n1. 입력\n\n2. 출력\n\n3. 수정\n\n번호 입력: ");
  String? option = stdin.readLineSync();
  print(option);

}
*/