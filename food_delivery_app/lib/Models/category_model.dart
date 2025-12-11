// class Category{
//   String image, name;
//   Category({required this.image, required this.name});
// }

// List<Category> myCategories = [
//   Category(
//     image: "assets/images/food1.jpg", 
//     name: 'Burger',
//   ),
//   Category(
//     image: "assets/images/pizza1.jpg", 
//     name: 'Pizza',
//   ),
//   Category(
//     image: "assets/images/cupcake1.jpg", 
//     name: 'Cup Cake',
//   ),
// ];

class CategoryModel {
   String image, name;
  CategoryModel({required this.image, required this.name}); 

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      image: json['image'] ?? "",  
      name: json['name'] ?? "",
    );
  }
}
