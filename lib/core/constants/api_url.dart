class ApiUrl {
  // TODO: replace with the base URL from the provided Postman collection.
  static const baseUrl = 'https://todo.progressivebyte.com';
  // auth
  static const register = '/api/v1/auth/register';
  static const login = '/api/v1/auth/login';
  static const refresh = '/api/v1/auth/refresh';
  static const logout = '/api/v1/auth/logout';
  static const me = '/api/v1/me';
  // locations
  static const locations = '/api/v1/locations';
  // todos
  static const todos = '/api/v1/todos';
  static const todosSync = '/api/v1/todos/sync';
}
