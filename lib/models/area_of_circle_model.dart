class AreaOfCircleModel {
  final double radius;

  AreaOfCircleModel({
    required this.radius,
  });

  // Calculate area of circle
  double calculate() {
    return 3.141592653589793 * radius * radius;
  }
}