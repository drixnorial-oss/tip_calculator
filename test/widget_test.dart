
import 'package:flutter_test/flutter_test.dart';
import 'package:tip_calculator/main.dart';

void main() {
  test('computeTip calculates tip and total correctly', () {
    final result = computeTip(1000, 15);

    expect(result.tip, 150.0);
    expect(result.total, 1150.0);
  });

  test('parseBill returns null for invalid input', () {
    expect(parseBill(''), null);
    expect(parseBill('abc'), null);
  });
}
