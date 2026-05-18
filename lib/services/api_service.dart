import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../models/item_model.dart';

class ApiException implements Exception {
  final String message;
  ApiException(this.message);

  @override
  String toString() => message;
}

class ApiService {
  static const String _baseUrl =
      'https://6a0ac53b21e4456256968479.mockapi.io/api/v1/items';

  static const Duration _timeout = Duration(seconds: 15);

  Future<List<Item>> fetchItems() async {
    try {
      final response = await http.get(Uri.parse(_baseUrl)).timeout(_timeout);

      if (response.statusCode == 200) {
        final List data = jsonDecode(response.body);
        return data.map((e) => Item.fromJson(e)).toList();
      } else {
        throw ApiException('Failed to load items: ${response.statusCode}');
      }
    } on SocketException {
      throw ApiException('No internet connection');
    } on FormatException {
      throw ApiException('Bad data format from server');
    } catch (e) {
      throw ApiException(e.toString());
    }
  }

  Future<Item> createItem(Item item) async {
    try {
      final response = await http
          .post(
            Uri.parse(_baseUrl),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode(item.toJson()),
          )
          .timeout(_timeout);

      if (response.statusCode == 201 || response.statusCode == 200) {
        return Item.fromJson(jsonDecode(response.body));
      } else {
        throw ApiException('Create failed: ${response.statusCode}');
      }
    } on SocketException {
      throw ApiException('No internet connection');
    } catch (e) {
      throw ApiException(e.toString());
    }
  }

  Future<Item> updateItem(Item item) async {
    if (item.id == null) {
      throw ApiException('Item ID is required');
    }

    try {
      final response = await http
          .put(
            Uri.parse('$_baseUrl/${item.id}'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode(item.toJson()),
          )
          .timeout(_timeout);

      if (response.statusCode == 200) {
        return Item.fromJson(jsonDecode(response.body));
      } else {
        throw ApiException('Update failed: ${response.statusCode}');
      }
    } on SocketException {
      throw ApiException('No internet connection');
    } catch (e) {
      throw ApiException(e.toString());
    }
  }

  Future<void> deleteItem(String id) async {
    try {
      final response =
          await http.delete(Uri.parse('$_baseUrl/$id')).timeout(_timeout);

      if (response.statusCode != 200 && response.statusCode != 204) {
        throw ApiException('Delete failed: ${response.statusCode}');
      }
    } on SocketException {
      throw ApiException('No internet connection');
    } catch (e) {
      throw ApiException(e.toString());
    }
  }
}
