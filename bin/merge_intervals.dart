import 'dart:math';

void main() {
  var intervals = [
    [4, 7],
    [1, 4],
  ];

  print(merge(intervals));
}

List<List<int>> merge(List<List<int>> intervals) {
  if (intervals.isEmpty) return [];

  // sort intervals by start
  intervals.sort((a, b) => a[0].compareTo(b[0]));

  List<List<int>> merged = [];
  List<int> current = intervals[0];

  for (int i = 1; i < intervals.length; i++) {
    List<int> mostRecent = intervals[i];
    if (mostRecent[0] <= current[1]) {
      // overlap → merge
      current[1] = max(current[1], mostRecent[1]);
    } else {
      // no overlap → push current, start new
      merged.add(List.from(current));
      current = mostRecent;
    }
  }

  merged.add(List.from(current));

  return merged;
}
