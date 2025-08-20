import 'package:flutter/services.dart';

class TextMasks {
  static final TextInputFormatter cepMask = FilteringTextInputFormatter.allow(
    RegExp('[0-9]'),
  );

  static String formatCep(String text) {
    // Remove todos os caracteres não numéricos
    final String numbers = text.replaceAll(RegExp('[^0-9]'), '');
    
    // Aplica a máscara 00.000-000
    if (numbers.length <= 2) {
      return numbers;
    } else if (numbers.length <= 5) {
      return '${numbers.substring(0, 2)}.${numbers.substring(2)}';
    } else if (numbers.length <= 8) {
      return '${numbers.substring(0, 2)}.${numbers.substring(2, 5)}-${numbers.substring(5)}';
    } else {
      return '${numbers.substring(0, 2)}.${numbers.substring(2, 5)}-${numbers.substring(5, 8)}';
    }
  }

  static String unformatCep(String text) => text.replaceAll(RegExp('[^0-9]'), '');

  static bool isValidCep(String cep) {
    final String numbers = unformatCep(cep);
    return numbers.length == 8;
  }
}
