import 'package:http/http.dart' as http;
import 'package:oncash_partner/utils/common_import.dart' hide MultipartFile, Response;
import 'package:path/path.dart' as path;

class ApiService {
  // Flag to prevent multiple logout navigations
  static bool _isLoggingOut = false;

  // GET Request
  static Future<dynamic> get(String endpoint) async {
    final url = Uri.parse('${ApiConfig.baseUrl}$endpoint');
    print('GET request to: $url');
    try {
      final response = await http.get(url);
      return _handleResponse(response);
    } catch (e) {
      throw Exception('GET request error: $e');
    }
  }

  static Future<dynamic> getWithToken(
      String endpoint, {
        int? page,
        int? limit,
        String? sortBy,
        double? minimumRating,
        double? distance,
      }) async {
    final url = Uri.parse('${ApiConfig.baseUrl}$endpoint');
    final uri = page != null
        ? url.replace(queryParameters: {'page': page.toString()})
        : url;

    print('GET request to: $uri');

    final token = SessionStorage.token;
    print("From API: $token");

    try {
      final response = await http.get(
        uri,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      return _handleResponse(response);
    } catch (e) {
      throw Exception('GET request error: $e');
    }
  }

  // POST Request
  static Future<dynamic> post(
      String endpoint,
      Map<String, dynamic> body,
      ) async {
    final url = Uri.parse('${ApiConfig.baseUrl}$endpoint');
    print('POST request to: $url');
    print('Request body: $body');
    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(body),
      );
      return _handleResponse(response);
    } catch (e) {
      throw Exception('POST request error: $e');
    }
  }

  // Common Response Handler with 401 auto-logout
  static dynamic _handleResponse(http.Response response) {
    print('Response status: ${response.statusCode}');
    print('Response body: ${response.body}');

    // Handle 401 Unauthorized - session expired
    if (response.statusCode == 401) {
      _performLogout();
      // Throw an exception after logout; the exception will be caught but
      // no toast will appear because the user is already navigated to login.
      throw Exception('Session expired');
    }

    if (StatusCodeHandler.handle(response.statusCode)) {
      return jsonDecode(response.body);
    } else {
      throw Exception('HTTP error: ${response.statusCode}');
    }
  }

  // Perform logout smoothly without any toast
  static void _performLogout() {
    if (_isLoggingOut) return;
    _isLoggingOut = true;

    // Clear all session data
    SessionStorage.clearAll();
    final box = GetStorage('persistent_auth_box');
    box.erase();

    // Immediately navigate to login screen
    Get.offAllNamed('/login');

    // Reset flag after navigation
    Future.delayed(const Duration(seconds: 1), () {
      _isLoggingOut = false;
    });
  }

  static Future<dynamic> postWithToken(
      String endpoint,
      Map<String, dynamic> body,
      BuildContext context, {
        XFile? file,
        String? fileKeyName,
      }) async {
    final url = Uri.parse('${ApiConfig.baseUrl}$endpoint');
    print('POST request (multipart/form-data) to: $url');
    print('Request body: $body');

    final token = SessionStorage.token;
    print("From API : Bearer $token");

    try {
      final request = http.MultipartRequest('POST', url);
      request.headers.addAll({'Authorization': 'Bearer $token'});

      body.forEach((key, value) {
        if (value != null) {
          request.fields[key] = value.toString();
        }
      });

      if (file != null) {
        final fileBytes = await file.readAsBytes();
        var part = http.MultipartFile.fromBytes(
          fileKeyName ?? 'profile_photo',
          fileBytes,
          filename: path.basename(file.path),
        );
        request.files.add(part);
        print('Added file: ${file.path} with size: ${fileBytes.length} bytes');
      }

      print('Request has ${request.files.length} file(s) and ${request.fields.length} field(s)');

      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);

      print("Response status: ${response.statusCode}");
      print("Response body: ${response.body}");

      return _handleResponse(response);
    } catch (e) {
      print('POST multipart request error: $e');
      throw Exception('POST request error: $e');
    }
  }

  static Future<dynamic> postWithTokenFiles(
      String endpoint,
      Map<String, dynamic> body,
      BuildContext context, {
        Map<String, XFile?>? files,
      }) async {
    final url = Uri.parse('${ApiConfig.baseUrl}$endpoint');
    print('POST request (multipart/form-data) to: $url');
    print('Request body: $body');

    final token = SessionStorage.token;
    print("From API : Bearer $token");

    try {
      final request = http.MultipartRequest('POST', url);
      request.headers['Authorization'] = 'Bearer $token';

      body.forEach((key, value) {
        if (value != null) {
          request.fields[key] = value.toString();
        }
      });

      if (files != null) {
        for (final entry in files.entries) {
          final fileKey = entry.key;
          final file = entry.value;
          if (file != null) {
            final fileBytes = await file.readAsBytes();
            request.files.add(
              http.MultipartFile.fromBytes(
                fileKey,
                fileBytes,
                filename: path.basename(file.path),
              ),
            );
            print('Added file [$fileKey]: ${file.path}');
          }
        }
      }

      print('Request has ${request.files.length} file(s) and ${request.fields.length} field(s)');

      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);

      print("Response status: ${response.statusCode}");
      print("Response body: ${response.body}");

      return _handleResponse(response);
    } catch (e) {
      print('POST multipart request error: $e');
      throw Exception('POST request error: $e');
    }
  }
}