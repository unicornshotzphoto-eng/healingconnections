    import 'package:http/http.dart' as http;
    import 'dart:convert';
    import 'package:shared_preferences/shared_preferences.dart';

    Future<String?> registerUser(String username, String email, String password) async {
      final response = await http.post(
        Uri.parse('http://10.0.2.2:8000/auth/register/'), // Use your Django backend URL
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'username': username, 'email': email, 'password': password}),
      );

      if (response.statusCode == 201) {
        return 'Registration successful!';
      } else {
        return 'Registration failed: ${jsonDecode(response.body)['detail']}';
      }
    }

    Future<String?> loginUser(String username, String password) async {
      final response = await http.post(
        Uri.parse('http://10.0.2.2:8000/auth/token/'), // Use your Django backend URL
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'username': username, 'password': password}),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('access_token', data['access']);
        await prefs.setString('refresh_token', data['refresh']);
        return 'Login successful!';
      } else {
        return 'Login failed: ${jsonDecode(response.body)['detail']}';
      }
    }