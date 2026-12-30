//CalculateEven

import 'dart:io';

int CalculateEven(List<int> array) {
  int sum = 0;

  for (int i = 0; i < array.length; i++) {
    if (array[i] % 2 == 0) {
      sum += array[i];
    }
  }

  return sum;
}

void main() {
  List<int> array = [];

  print('Enter 6 numbers:');
  for (int i = 0; i < 6; i++) {
    int num = int.parse(stdin.readLineSync()!);
    array.add(num);
  }

  print('The sum of even numbers is: ${CalculateEven(array)}');
}
