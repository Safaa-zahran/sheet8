// Q3
void main() {
  Person person = Person();

  person.firstName = 'safaa';
  person.lastName  = 'zahran';
  print('Full Name: ${person.fullName}');

  person.firstName = '';
  person.lastName  = '';
}

class Person {
  String _firstName = 'Unknown';
  String _lastName  = 'Unknown';

  String get firstName => _firstName;
  String get lastName  => _lastName;

  String get fullName => '$_firstName $_lastName';

  set firstName(String value) {
    if (value.isEmpty) {
      print('Invalid name');
    } else {
      _firstName = value;
    }
  }

  set lastName(String value) {
    if (value.isEmpty) {
      print('Invalid name');
    } else {
      _lastName = value;
    }
  }
}