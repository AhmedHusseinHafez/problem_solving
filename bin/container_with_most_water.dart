import 'dart:math';

void main() {
  var height = [1, 8, 6, 2, 5, 4, 8, 3, 7];
  print(maxArea(height));
}

int maxArea(List<int> height) {
  int left = 0;
  int right = height.length - 1;
  int maxArea = 0;

  while (left < right) {
    int width = right - left;
    int h = height[left] < height[right] ? height[left] : height[right];
    int area = width * h;
    maxArea = max(maxArea, area);

    // Move the pointer of the smaller height
    if (height[left] < height[right]) {
      left++;
    } else {
      right--;
    }
  }

  return maxArea;
}
