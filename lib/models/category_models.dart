class CategoryModel {
  final String image;
  final String categoryName;

  const CategoryModel({required this.image, required this.categoryName});
}

class ListCategory {
  final List<CategoryModel> categories = const [
    CategoryModel(
      image: 'assets/images/business.jpg',
      categoryName: 'Business',
    ),
    CategoryModel(
      image: 'assets/images/entertaiment.jpg',
      categoryName: 'Entertainment',
    ),
    CategoryModel(image: 'assets/images/health.jpg', categoryName: 'Health'),
    CategoryModel(image: 'assets/images/science.jpg', categoryName: 'Science'),
    CategoryModel(
      image: 'assets/images/technology.jpeg',
      categoryName: 'Technology',
    ),
    CategoryModel(image: 'assets/images/sports.jpg', categoryName: 'Sports'),
    CategoryModel(image: 'assets/images/general.jpg', categoryName: 'General'),
  ];
}
