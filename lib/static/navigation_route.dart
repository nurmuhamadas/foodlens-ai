enum NavigationRoute {
  mainRoute("/"),
  cameraRoute("/camera"),
  resultRoute("/result");

  final String name;
  const NavigationRoute(this.name);
}
