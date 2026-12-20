class SimpleInterestModel {
  final double principal;
  final double rate;
  final double time;

  SimpleInterestModel({
    required this.principal,
    required this.rate,
    required this.time,
  });

  // Calculate simple interest
  double calculate() {
    return (principal * rate * time) / 100;
  }
}