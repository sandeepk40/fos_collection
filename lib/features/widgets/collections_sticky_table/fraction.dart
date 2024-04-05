class Fraction {
  int numerator;
  int denominator;

  Fraction(this.numerator, this.denominator);

  Fraction operator +(Fraction other) {
    int newNumerator = numerator + other.numerator;
    int newDenominator = denominator + other.denominator;
    return Fraction(newNumerator, newDenominator);
  }

  @override
  String toString() {
    return '$numerator/$denominator';
  }
}
