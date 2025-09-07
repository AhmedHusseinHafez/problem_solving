void main() {
  print(twoSum([2, 1, 5, 3], 4));
}

List<int> twoSum(List<int> nums, int target) {
  for (var i = 0; i < nums.length; i++) {
    for (var j = i + 1; j < nums.length; j++) {
      if (nums[i] + nums[j] == target) {
        return [i, j];
      }
    }
  }
  return [];
}

// List<int> twoSum(List<int> nums, int target) {
//   for (var i = 0; i < nums.length; i++) {
//     int guess = target - nums[i];
//     int guessIndex = nums.indexOf(guess);

//     if (guessIndex != -1 && guessIndex != i) {
//       return [i, guessIndex];
//     }
//   }
//   return [];
// }

// List<int> twoSum(List<int> nums, int target) {
//   final Map<int, int> map = {}; // value → index
//   for (int i = 0; i < nums.length; i++) {
//     int complement = target - nums[i];
//     if (map.containsKey(complement)) {
//       return [map[complement]!, i];
//     }
//     map[nums[i]] = i;
//   }
//   return [];
// }
