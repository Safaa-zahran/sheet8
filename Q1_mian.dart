// Q1
void main() {
  Temperature temp = Temperature();

  
  temp.celsius = 25;
  print('Celsius   : ${temp.celsius}°C');
  print('Fahrenheit: ${temp.fahrenheit}°F');

  
  temp.celsius = 150;

  
}

class Temperature {
  double _celsius = 0;

  
  double get celsius => _celsius;

  
  double get fahrenheit => (_celsius * 9 / 5) + 32;

  
  set celsius(double value) {
    if (value < -100 || value > 100) {
      print('Invalid temperature');
    } else {
      _celsius = value;
    }
  }
}