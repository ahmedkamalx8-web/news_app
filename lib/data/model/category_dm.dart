class CategoryDm{
  String id;
  String name;
  String image;
  CategoryDm(this.id, this.name, this.image);
  static List<CategoryDm> categories =[
    CategoryDm("general", "general", "assets/images/general.png"),
    CategoryDm("business", "business", "assets/images/busniess.png"),
    CategoryDm("sports", "sports", "assets/images/sport.png"),
    CategoryDm("technology", "technology", "assets/images/technology.png"),
    CategoryDm("entertainment", "entertainment", "assets/images/entertainment.png"),
    CategoryDm("health", "health", "assets/images/helth.png"),
    CategoryDm("science", "science", "assets/images/science.png"),

  ];

}