enum NavigationRoute {
  mainRoute("/"),
  cameraRoute("/camera"),
  resultRoute("/result"),
  recipeDetailRoute("/recipe-detail");

  final String name;
  const NavigationRoute(this.name);
}
