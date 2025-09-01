import 'package:flutter_test/flutter_test.dart';
import 'package:testing/utils/validator.dart';


void main() {
  test('Email valid harus return true', () {
    expect(Validator.isValidEmail("test@example.com"), true);
  });

  test('Email tidak valid harus return false', () {
    expect(Validator.isValidEmail("testexample.com"), false);
  });
}
