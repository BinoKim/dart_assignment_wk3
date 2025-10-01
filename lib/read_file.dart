import 'dart:io';
import 'dart:convert';

List<String> myFile = [];

void readFile(String name) {
  var myFile = File(name).readAsString();

}
