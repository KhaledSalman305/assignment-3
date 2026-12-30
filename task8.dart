//getDistinctNumbers

import 'dart:io';

void getDistinctNumbers(List<int> numbers) {
  List<int> distinct = [];

  for (int i = 0; i < numbers.length; i++) {
    if (!distinct.contains(numbers[i])) {
      distinct.add(numbers[i]);
    }
  }

  print('The number of distinct numbers is ${distinct.length}');
  stdout.write('The distinct numbers are: ');
  for (int i = 0; i < distinct.length; i++) {
    stdout.write('${distinct[i]}${i < distinct.length - 1 ? ' ' : ''}');
  }
  print('');
}

void main() {
  List<int> numbers = [];

  print('Enter 10 numbers:');
  for (int i = 0; i < 10; i++) {
    int num = int.parse(stdin.readLineSync()!);
    numbers.add(num);
  }

  getDistinctNumbers(numbers);
}
