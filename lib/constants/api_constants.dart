class ApiConstants {
  static const String baseUrl =
      'https://showroom-drool-haggler.ngrok-free.dev/api/v1';

  static const String login = '/auth/login';
  static const String signup = '/auth/signup';
  static const String refresh = '/auth/refresh';
  static const String me = '/me';
  static const String logout = '/auth/logout';
  static const String donors = '/donors';
  static String donorDetails(String donorId) {
    return '$donors/$donorId';
  }

  static const String savedDonors = '/saved-donors';

  static String removeSavedDonor(String donorId) {
    return '$savedDonors/$donorId';
  }

  static const String requests = '/requests';
  static String requestResponses(String requestId) {
    return '$requests/$requestId/responses';
  }

  static String requestDetails(String requestId) {
    return '$requests/$requestId';
  }
}