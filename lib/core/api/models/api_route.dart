enum ApiMethod { get, post, put, delete, patch }

class ApiRoute {
  ApiRoute({
    required this.path,
    required this.method,
    this.body,
    this.queryParameters,
    this.formData,
  });

  final String path;

  final ApiMethod method;

  final Map<String, dynamic>? body;

  final Map<String, String>? queryParameters;

  final Map<String, dynamic>? formData;
}
