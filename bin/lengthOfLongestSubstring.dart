import 'dart:math';

void main() {
  // String s = "abcabcbb";
  // String s = "bbbbb";
  // String s = "pwwkew";
  // String s = "";
  // String s = " ";
  // String s = "au";
  String s = "qrsvbspk";
  int lOLS = lengthOfLongestSubstring(s);
  print(lOLS);
}

int lengthOfLongestSubstring(String s) {
  if (s.isEmpty) {
    return 0;
  }
  Set<String> seen = {};
  int left = 0;
  int maxLength = 1;

  for (int right = 0; right < s.length; right++) {
    while (seen.contains(s[right])) {
      seen.remove(s[left]);
      left++;
    }
    seen.add(s[right]);
    maxLength = max(maxLength, right - left + 1);
  }

  return maxLength;
}
