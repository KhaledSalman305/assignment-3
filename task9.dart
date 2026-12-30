//CountGeneral

import 'dart:io';

void CountGeneral(List<int> numbers) {
  List<int> counted = [];

  for (int i = 0; i < numbers.length; i++) {
    int current = numbers[i];

    if (counted.contains(current)) {
      continue;
    }

    int count = 0;
    for (int j = 0; j < numbers.length; j++) {
      if (numbers[j] == current) {
        count++;
      }
    }

    counted.add(current);
    print('$current->$count');
  }
}

void main() {
  List<int> numbers = [];

  print('Enter 6 numbers:');
  for (int i = 0; i < 6; i++) {
    int num = int.parse(stdin.readLineSync()!);
    numbers.add(num);
  }

  CountGeneral(numbers);
}
