// Given two strings s and t, return true if t is an anagram of s, and false otherwise.

bool isAnagram(String s, String t) {
  if (s.length != t.length) return false;

  Map<String, int> count = {};

  for (int i = 0; i < s.length; i++) {
    count[s[i]] = (count[s[i]] ?? 0) + 1;
    count[t[i]] = (count[t[i]] ?? 0) - 1;
  }

  return count.values.every((v) => v == 0);
}

void main() {
  print(isAnagram('anagram', 'nagaram')); 
  print(isAnagram('rat', 'car'));         
  print(isAnagram('listen', 'silent'));   
}