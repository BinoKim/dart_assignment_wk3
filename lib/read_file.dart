import 'dart:io';
import 'dart:convert';

import 'package:dart_assignment_wk3/class_definition.dart';

// 텍스트 파일을 불러와서 줄 별로 나누고 다시 콤마를 기준으로 인덱스를 나눠 리스트쌍으로 저장하는 함수
final finalList = <List<Map<String, dynamic>>>[];

void loadFile(String fileName) {
  
  List<Map<String, String>> splitInfo = [];
  try {
    final studentInfo = File(fileName).readAsLinesSync();
    
    // 불러온 텍스트파일 인덱스 확인
    //print(studentInfo);
    //print(studentInfo[1]);

    // 콤마로 스플릿 해도 그 쌍을 유지한 채 리스트에 넣기
    for (String line in studentInfo) {
      final parts = line.split(',');

      String studentName = parts[0];
      String studentScore = parts[1];

      splitInfo.add({'studentName': studentName, 'studentScore': studentScore});
    }
/*
    // 리스트 안의 쌍 확인
    print(splitInfo);
    print(splitInfo.[0][0]);
    print(splitInfo[1][0]);
*/

  } catch (e) {
    print("파일을 읽을 수 없습니다: ${fileName}");
  }
  
}
