class Recipemodel {
  final String id;
  final String title;
  final String image;
  final String kitchenstories;
  final String authorname;
  final String profilepicture;
  final bool isveg;
  Recipemodel({
    required this.id,
    required this.title,
    required this.authorname,
    required this.image,
    required this.kitchenstories,
    required this.isveg,
    required this.profilepicture,
  });
}
