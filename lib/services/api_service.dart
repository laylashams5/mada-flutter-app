import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:path/path.dart';

class ApiService {
  final String baseUrl = 'https://henna.aminbha.com/api/v1';

  Future<Map<String, dynamic>> getData(
      String endpoint, String? authToken, String? lang) async {
    final response = await http.get(Uri.parse('$baseUrl/$endpoint'), headers: {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $authToken',
      'Accept-Language': '$lang'
    });
    return _processResponse(response);
  }

  Future<Map<String, dynamic>> postData(String endpoint,
      Map<String, dynamic>? data, String? authToken, String? lang) async {
    if (data != null &&
        data.containsKey('image') &&
        File(data['image']).existsSync()) {
      final uri = Uri.parse('$baseUrl/$endpoint');
      final request = http.MultipartRequest('POST', uri);

      request.headers.addAll({
        'Authorization': 'Bearer $authToken',
        'Accept-Language': '$lang',
      });

      data.forEach((key, value) {
        if (key != 'image') {
          request.fields[key] = value.toString();
        }
      });

      final file = File(data['image']);
      request.files.add(await http.MultipartFile.fromPath(
        'image',
        file.path,
        contentType: MediaType('image', basename(file.path)),
      ));

      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);

      return _processResponse(response);
    } else {
      final response = await http.post(
        Uri.parse('$baseUrl/$endpoint'),
        headers: <String, String>{
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $authToken',
          'Accept-Language': '$lang'
        },
        body: data != null ? jsonEncode(data) : null,
      );

      debugPrint('response ${response.body} ${response.statusCode}');
      return _processResponse(response);
    }
  }

  Future<Map<String, dynamic>> putData(String endpoint,
      Map<String, dynamic>? data, String? lang, String? authToken) async {
    final response = await http.put(
      Uri.parse('$baseUrl/$endpoint'),
      headers: <String, String>{
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $authToken',
        'Accept-Language': '$lang'
      },
      body: jsonEncode(data),
    );

    return _processResponse(response);
  }

  Future deleteData(String endpoint, String? lang, 
      Map<String, dynamic>? data, String? authToken) async {
    final response = await http.delete(
      Uri.parse('$baseUrl/$endpoint'),
      headers: <String, String>{
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $authToken',
        'Accept-Language': '$lang'
      },
      body: jsonEncode(data),
    );

    return _processResponse(response);
  }

  Map<String, dynamic> _processResponse(
    http.Response response,
  ) {
    debugPrint('response ${response.body} ${response.statusCode}');
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else if (response.statusCode == 401) {
      return json.decode(response.body);
    } else {
      return json.decode(response.body);
    }
  }
}
