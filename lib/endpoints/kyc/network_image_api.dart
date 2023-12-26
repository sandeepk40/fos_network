import "dart:typed_data";
import "package:http/http.dart" as http;

class NetworkImageApi {
  Future<Uint8List> getMaskedAadhaarImage(String imageUrl) async {
    var response = await http.get(Uri.parse(imageUrl));
    return response.bodyBytes;
  }
}
