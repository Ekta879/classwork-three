class AirthmeticModel {
  final double first;
  final double second;
  AirthmeticModel({required this.first, required this.second});

  double add() {
    return first + second;
  }

  double subtract() {
    return first - second;
  }

  double? divide() {
    if (second == 0) return null;
    return first / second;
  }

  double multiply() {
    return first * second;
  }

  double? calculate(String operator) {
    switch (operator) {
      case '+':
        return add();

      case '-':
        return subtract();

      case '/':
        //Ternary Operator
        return divide();

      case '*':
        return multiply();

      default:
        return null;
    }
  }
}
