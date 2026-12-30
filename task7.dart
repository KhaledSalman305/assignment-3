//reverseArray

import 'dart:io';

void reverseArray(List<int> array) {
  for (int i = array.length - 1; i >= 0; i--) {
    stdout.write('${array[i]} ');
  }
  print('');
}

void main() {
  List<int> array = [];

  print('Enter 10 integers:');
  for (int i = 0; i < 10; i++) {
    int num = int.parse(stdin.readLineSync()!);
    array.add(num);
  }

  reverseArray(array);
}
