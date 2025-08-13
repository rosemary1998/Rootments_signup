import 'dart:convert';

import 'package:google_signup/models/employeeModel.dart';
import 'package:http/http.dart' as http;

class AuthService {
  String _apiUrl =
      'https://script.google.com/macros/s/AKfycbxbG3Zrp8cuGmVMUtH3MB5JIOulR2nZ7dc81d67toYJNIupxuxjtdJAPGYmTgWs9dLT/exec';

  static const String prefLoggedIn = 'logged_in';
  static const String prefEmployeeJson = 'employee_json';
  static EmployeeData? currentEmployeeData;

  Future<Map<String, dynamic>> postValidate({
    required String employeeId,
    required String email,
  }) async {
    final uri = Uri.parse(_apiUrl);
    final body = jsonEncode({'employeeId': employeeId, 'email': email});
    final resp = await http.post(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: body,
    );
    if (resp.statusCode >= 200) {
      final decoded = JsonDecoder(resp.body as Object? Function(Object? key, Object? value)?);
      return decoded as Map<String, dynamic>;
    } else {
      throw Exception('error');
    }
  }
}
