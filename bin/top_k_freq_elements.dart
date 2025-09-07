void main() {
  print(topKFrequent([1, 2, 1, 2, 1, 2, 3, 1, 3, 2], 2));
}

//o(n log n)
List<int> topKFrequent(List<int> nums, int k) {
  Map<int, int> seenTable = {};

  // 1) Count frequencies
  for (int i = 0; i < nums.length; i++) {
    seenTable[nums[i]] = (seenTable[nums[i]] ?? 0) + 1;
  }
  // 2) Convert map entries to list and sort by frequency (descending)
  var sortedEntries = seenTable.entries.toList()
    ..sort((a, b) => b.value.compareTo(a.value));

  // 3) Convert sorted entries back to a map
  Map<int, int> sortedMap = Map.fromEntries(sortedEntries);

  // 4) Take top k keys
  return sortedMap.keys.take(k).toList();
}

//o(n)
List<int> topKFrequentWithBuckets(List<int> nums, int k) {
  // 1) Count frequencies
  Map<int, int> freq = {};
  for (var num in nums) {
    freq[num] = (freq[num] ?? 0) + 1;
  }
  print(freq);

  // 2) Prepare buckets: index = frequency, value = list of numbers
  List<List<int>> buckets = List.generate(nums.length + 1, (_) => []);

  for (var entry in freq.entries) {
    buckets[entry.value].add(entry.key);
  }
  print(buckets);

  // 3) Collect top k from highest frequency down
  List<int> result = [];
  for (int i = buckets.length - 1; i >= 0 && result.length < k; i--) {
    if (buckets[i].isNotEmpty) {
      for (var num in buckets[i]) {
        result.add(num);
        if (result.length == k) break;
      }
    }
  }

  return result;
}
