import "dart:typed_data";

import "package:convert/convert.dart";

String convertAesToString(Uint8List encodeHash) {
  BigInt number = BigInt.parse(hex.encode(encodeHash), radix: 16);

  String hexString = number.toRadixString(16);

  return hexString;
}
