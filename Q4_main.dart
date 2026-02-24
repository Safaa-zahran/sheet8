// Q4
void main() {
  print(isValid('()'));      
  print(isValid('()[]{}'));  
  print(isValid('(]'));      
  print(isValid('([)]'));    
  print(isValid('{[]}'));    
}

bool isValid(String s) {
  List<String> stack = [];

  Map<String, String> pairs = {')': '(', '}': '{', ']': '['};

  for (String c in s.split('')) {
    if (!pairs.containsKey(c)) {
      stack.add(c);
    } else if (stack.isEmpty || stack.last != pairs[c]) {
      return false;
    } else {
      stack.removeLast();
    }
  }

  return stack.isEmpty;
}
