//containsValue

import 'dart:io';

void containsValue(List<int> array, int target) {
  for (int i = 0; i < array.length; i++) {
    if (array[i] == target) {
      print('Yes');
      return;
    }
  }
  print('No');
}

void main() {
  List<int> array = [];

  print('Please enter 4 numbers:');
  for (int i = 0; i < 4; i++) {
    int num = int.parse(stdin.readLineSync()!);
    array.add(num);
  }

  print('Enter the target value to search for:');
  int target = int.parse(stdin.readLineSync()!);

  containsValue(array, target);
}
