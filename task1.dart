// getMin

import 'dart:io';

int getMin(List<int> array) {
  int min = array[0];

  for (int i = 1; i < array.length; i++) {
    if (array[i] < min) {
      min = array[i];
    }
  }
  return min;
}

void main() {
  List<int> array = [];

  print('Please enter 4 numbers');
  for (int i = 0; i < 4; i++) {
    int num = int.parse(stdin.readLineSync()!);
    array.add(num);
  }

  print('The min number is : ${getMin(array)}');
}
