import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/shoes_model.dart';

class ApiService {
  Future<List<ShoesModel>> getShoes() async {
    final response = await http.get(
      Uri.parse('https://shoes-collections.p.rapidapi.com/shoes'),
      headers: {
        'x-rapidapi-key': '9f88a34d8dmsh09b777b4d03d800p135d11jsnc056022a0cba',
        'x-rapidapi-host': 'shoes-collections.p.rapidapi.com',
      },
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      return List<ShoesModel>.from(
        data.map((e) => ShoesModel.fromJson(e)),
      );
    } else {
      throw Exception("API xato");
    }
  }
}