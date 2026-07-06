// ignore_for_file: constant_identifier_names

enum JwlRoute {
  HomePage(
    absolutePath: '/',
    path: '/',
    name: 'home',
  ),
  LoginPage(
    absolutePath: '/login',
    path: '/login',
    name: 'login',
  ),
  ;

  final String absolutePath;
  final String path;
  final String name;

  const JwlRoute({
    required this.absolutePath,
    required this.path,
    required this.name,
  });
}
