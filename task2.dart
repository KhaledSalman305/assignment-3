//getSecondSmallest

import 'dart:io';

int getSecondSmallest(List<int> array) {
  int smallest = array[0];
  int secondSmallest = array[0];

  for (int i = 0; i < array.length; i++) {
    if (array[i] < smallest) {

      secondSmallest = smallest;
      smallest = array[i];
    }
    else if (array[i] < secondSmallest && array[i] != smallest) {
      secondSmallest = array[i];
    }
  }

  return secondSmallest;
}

void main() {
  List<int> array = [];

  print('Enter 6 numbers:');
  for (int i = 0; i < 6; i++) {
    int num = int.parse(stdin.readLineSync()!);
    array.add(num);
  }

  print('The second smallest number is: ${getSecondSmallest(array)}');
}
