// class FoodModel {
//   String imageCard, imageDetail, name;
//   double price, rate;
//   String specialItems;
//   String category;

//   FoodModel({
//     required this.imageCard,
//     required this.imageDetail,
//     required this.name,
//     required this.price,
//     required this.rate,
//     required this.specialItems,
//     required this.category,
//   });
// }

// List<FoodModel> foodProduct = [
//   FoodModel(
//     imageCard: "assets/images/product/cupcake2.jpg",
//     imageDetail: "assets/images/product/cupcake3.jpg",
//     name: "Cup Cake",
//     price: 7.50,
//     rate: 4.5,
//     specialItems: "Chocolate Vanilla",
//     category: "Ice Cream"
//   ),
//   FoodModel(
//     imageCard: "assets/images/product/food5.jpg",
//     imageDetail: "assets/images/product/food5.jpg",
//     name: "Beef Burger",
//     price: 10.50,
//     rate: 4.9,
//     specialItems: "Cheese Mozarella",
//     category: "Burger"
//   ),
//   FoodModel(
//     imageCard: "assets/images/product/pizza2.jpg",
//     imageDetail: "assets/images/product/pizza2.jpg",
//     name: "Cup Cake",
//     price: 5.50,
//     rate: 4.2,
//     specialItems: "Chocolate Vanilla",
//     category: "Pizza"
//   ),
// ];



var desc = "This is a special types of items, often served with cheese, lettuce, tomato, onion, beef";

class FoodModel {
  final String imageCard;
  final String id;
  final String imageDetail;
  final String name;
  final double price;
  final double rate;
  final String specialItems;
  final String category;
  final int kcal;
  final String time;

  FoodModel({
    required this.imageCard,
    required this.imageDetail,
    required this.name,
    required this.price,
    required this.rate,
    required this.specialItems,
    required this.category,
    required this.kcal,
    required this.time,
    required this.id,
  });

  factory FoodModel.fromJson(Map<String, dynamic> json) {
    return FoodModel(
      imageCard: json['imageCard'] ?? "",
      imageDetail: json['imageDetail'] ?? "",
      name: json['name'] ?? "",
      price: (json['price'] ?? 0).toDouble(),
      rate: (json['rate'] ?? 0).toDouble(),
      specialItems: json['specialItems'] ?? "",
      category: json['category'] ?? "",
      kcal: json['kcal'] ?? 0,
      time: json['time'] ?? "",
      id: json['id'] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "imageCard": imageCard,
      "imageDetail": imageDetail,
      "name": name,
      "price": price,
      "rate": rate,
      "specialItems": specialItems,
      "category": category,
      "kcal": kcal,
      "time": time,
      "id": id,
    };
  }
}








// class FoodModel {
//   final String imageCard;
//   final String id;
//   final String imageDetail;
//   final String name;
//   final double price;
//   final double rate;
//   final String specialItems;
//   final String category;
//   final int kcal;
//   final String time;

//   FoodModel({
//     required this.imageCard,
//     required this.imageDetail,
//     required this.name,
//     required this.price,
//     required this.rate,
//     required this.specialItems,
//     required this.category,
//     required this.kcal,
//     required this.time,
//     required this.id,
//   });
// }

// factory FoodModel.fromJson(Map<String, dynamic> json) {
//   return FoodModel(
//     imageCard: json['image'] ?? "",  
//     imageDetail: , 
//     name: name, 
//     price: price, 
//     rate: rate, 
//     specialItems: specialItems, 
//     category: category, 
//     kcal: kcal, 
//     time: time, 
//     id: 
//   )
// }