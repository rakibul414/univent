class ApiConstants {
  // Base URL - Update this with your actual backend URL
  static const String baseUrl = 'https://api.univent.com';
  
  // API Timeouts
  static const int connectTimeout = 30000; // 30 seconds
  static const int receiveTimeout = 30000; // 30 seconds
  
  // API Endpoints
  static const String authEndpoint = '/api/auth';
  static const String eventsEndpoint = '/api/events';
  static const String usersEndpoint = '/api/users';
  static const String ticketsEndpoint = '/api/tickets';
  
  // Headers
  static const Map<String, String> defaultHeaders = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };
}
