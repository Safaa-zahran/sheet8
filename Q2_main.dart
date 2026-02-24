// Q2
void main() {
  Rectangle rect = Rectangle();

  
  rect.width  = 10;
  rect.height = 5;
  print('Width : ${rect.width}');
  print('Height: ${rect.height}');
  print('Area  : ${rect.area}');

  
  rect.width = 20;
  print('\nAfter updating width to 20:');
  print('Area  : ${rect.area}');

  
  rect.height = -3;

}

class Rectangle {
  double _width  = 1;
  double _height = 1;

  
  double get width  => _width;
  double get height => _height;

  
  double get area => _width * _height;

  
  set width(double value) {
    if (value <= 0) {
      print('Invalid value for width');
    } else {
      _width = value;
    }
  }

  set height(double value) {
    if (value <= 0) {
      print('Invalid value for height');
    } else {
      _height = value;
    }
  }
}