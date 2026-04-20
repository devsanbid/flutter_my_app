import 'package:my_app/views/area_of_circle_view.dart';

class AreaOfCircleModel {
  final double r;
  
  AreaOfCircleModel({required this.r});


  double calculateArea() {
    return 3.14 * r * r;
  }
}
