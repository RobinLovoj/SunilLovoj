import 'package:flutter/material.dart';

extension Utility on BuildContext {
  void nextEditableTextFocus() {
    do {
      FocusScope.of(this).nextFocus();
    } while (FocusScope.of(this).focusedChild!.context == null);
  }
}

extension StringCasingExtension on String {
  String toCapitalized() =>
      length > 0 ? '${this[0].toUpperCase()}${substring(1).toLowerCase()}' : '';
  String toTitleCase() => replaceAll(RegExp(' +'), ' ')
      .split(' ')
      .map((str) => str.toCapitalized())
      .join(' ');
}

extension ListUtils<T> on List<T> {
  num sumBy(num f(T element)) {
    num sum = 0;
    for (var item in this) {
      sum += f(item);
    }
    return sum;
  }

  double sumByDouble(double f(T element)) {
    double sum = 0.0;
    for (var item in this) {
      sum += f(item);
    }
    return sum;
  }
}

extension ListOfPosableSum<T> on List<T> {
  List<List<int>>? possibleSum(List<int> arr, int n, int sum) {
    List<List<int>>? data = [];
    for (int i = 0; i < n; i++) {
      for (int j = (i + 1); j < n; j++) {
        if ((arr[i] + arr[j]) == sum) {
          data.add([arr[i]] + [arr[j]]);
        }
      }
    }
    return data;
  }
}

Future<List<List<int>>>? possibleSum(List<int> arr, int n, int sum,
    {List<int>? discount}) async {
  List<List<int>>? data = [];
  for (int i = 0; i < n; i++) {
    for (int j = (i + 1); j < n; j++) {
      if ((arr[i] + arr[j]) == sum) {
        data.add([arr[i]] + [arr[j]]);
      }
    }
  }

  return data;
}

List<List<int>> getCombinationsWithoutRepetitionAndDuplicates(
    {required List<int> arr, required int target}) {
  List<List<int>> result = [];

  void backtrack(int index, int currentSum, List<int> currentCombination) {
    if (currentSum == target) {
      result.add(List.from(currentCombination));
      return;
    }

    if (currentSum > target || index >= arr.length) {
      return;
    }

    backtrack(index + 1, currentSum, currentCombination);

    currentCombination.add(arr[index]);
    backtrack(index + 1, currentSum + arr[index], currentCombination);
    currentCombination.removeLast();
  }

  arr.sort();
  backtrack(0, 0, []);
  return result.toSet().toList();
}
