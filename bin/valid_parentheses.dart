void main() {
  print(isValid("([])"));
}

bool isValid(String s) {
  List<String> stack = [];

  for (var i = 0; i < s.length; i++) {
    if (stack.isEmpty && (s[i] == ")" || s[i] == "]" || s[i] == "}")) {
      return false;
    } else if (s[i] == "(" || s[i] == "[" || s[i] == "{") {
      stack.add(s[i]);
    } else if (s[i] == ")") {
      if (stack.last == "(") {
        stack.removeLast();
      } else {
        return false;
      }
    } else if (s[i] == "]") {
      if (stack.last == "[") {
        stack.removeLast();
      } else {
        return false;
      }
    } else if (s[i] == "}") {
      if (stack.last == "{") {
        stack.removeLast();
      } else {
        return false;
      }
    }
  }

  return stack.isEmpty;
}
