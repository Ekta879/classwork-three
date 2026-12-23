class SimpleInterest {
  final double principal;
  final double rate;
  final double time;
  SimpleInterest({
    required this.principal,
    required this.rate,
    required this.time,
  });
  double calculate() {
    return principal * rate * time / 100;
  }
}
