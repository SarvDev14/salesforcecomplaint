import 'dart:convert';
import 'package:http/http.dart' as http;

class ComplaintService {
  static const String instanceUrl =
      'https://thinqloudsolutions66-dev-ed.develop.my.salesforce.com';

  static const String accessToken =
      '00DWU00000fn5CC!AQEAQKEZPBkXcSDzBCrbCzqc4kNjSJ3zUn3ZfOE0p.bI.RDZiyrc0j5CCazVBUbVHeMAE13TKfMDAUg77qOA43lK_ThC3RL.'; // dev only

  static Future<Map<String, dynamic>> createComplaint({
    required String title,
    required String description,
    required String priority,
    required String userEmail,
  }) async {
    final url = Uri.parse(
      '$instanceUrl/services/apexrest/complaints',
    );

    final response = await http.post(
      url,
      headers: {
        'Authorization': 'Bearer $accessToken',
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'title': title,
        'description': description,
        'priority': priority,
        'userEmail': userEmail,
      }),
    );

    if (response.statusCode == 201 || response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception(response.body);
    }
  }
}
