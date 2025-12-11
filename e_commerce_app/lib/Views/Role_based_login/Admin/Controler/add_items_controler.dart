import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:e_commerce_app/Views/Role_based_login/Admin/Model/add_items_model.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

// Provider definition
final addItemProvider = StateNotifierProvider<AddItemNotifier, AddItemState>(
  (ref) => AddItemNotifier(),
);

// Notifier class
class AddItemNotifier extends StateNotifier<AddItemState> {
  AddItemNotifier() : super(AddItemState()) {
    fetchCategory();
  }

  final CollectionReference items = FirebaseFirestore.instance.collection(
    "items",
  );
  
  final CollectionReference categoriesCollection = FirebaseFirestore.instance
      .collection("Category");

  void pickImage() async {
    try {
      final PickedFile = await ImagePicker().pickImage(
        source: ImageSource.gallery,
      );
      if (PickedFile != null) {
        state = state.copyWith(imagePath: PickedFile.path);
      }
    } catch (e) {
      throw Exception("Error saving item:$e");
    }
  }

  void setSelectedCategory(String? category) {
    state = state.copyWith(selectedCategory: category);
  }

  //? to add and remove size
  void addSize(String size) {
    state = state.copyWith(sizes: [...state.sizes, size]);
  }

  void removeSize(String size) {
    state = state.copyWith(sizes: state.sizes.where((s) => s != size).toList());
  }

  //? to add and remove size
  void addColor(String color) {
    state = state.copyWith(colors: [...state.colors, color]);
  }

  void removeColor(String color) {
    state = state.copyWith(
      colors: state.colors.where((c) => c != color).toList(),
    );
  }

  void toggleDiscount(bool? isDiscounted) {
    state = state.copyWith(isDiscounted: isDiscounted);
  }

  void setDiscountedPercentage(String percentage) {
    state = state.copyWith(discountPercentage: percentage);
  }

  void setLoading(bool isLoading) {
    state = state.copyWith(isLoading: isLoading);
  }

  Future<void> fetchCategory() async {
    try {
      final snapshot = await categoriesCollection.get();

      final categories = snapshot.docs
          .map(
            (doc) =>
                (doc.data() as Map<String, dynamic>)['name']?.toString() ?? '',
          )
          .where((name) => name.isNotEmpty)
          .toList();

      print("Fetched categories: $categories"); // Debug print

      state = state.copyWith(categories: categories);
    } catch (e) {
      print("Error fetching categories: $e");
      state = state.copyWith(categories: []); // fallback
    }
  }

  Future<void> uploadAndSaveItem(String name, String price) async {
    if (name.isEmpty ||
        price.isEmpty ||
        state.imagePath == null ||
        state.selectedCategory == null ||
        state.sizes.isEmpty ||
        state.colors.isEmpty ||
        (state.isDiscounted && state.discountPercentage == null)) {
      throw Exception("Please fill all the field and upload an image");
    }
    state = state.copyWith(isLoading: true);
    try {
      // ? upload image to firebase storage
      final fileName = DateTime.now().microsecondsSinceEpoch.toString();
      final reference = FirebaseStorage.instance.ref().child("image/$fileName");
      await reference.putFile(File(state.imagePath!));
      final imageUrl = await reference.getDownloadURL();

      // ? save item to firestore
      final String uid = FirebaseAuth.instance.currentUser!.uid;
      await items.add({
        'name': name,
        'price': int.tryParse(price),
        'image': imageUrl,
        'uploadedBy': uid,
        'category': state.selectedCategory,
        'size': state.sizes,
        'fcolor': state.colors,
        'isDiscounted': state.isDiscounted,
        'discountPercentage': state.isDiscounted
            ? int.tryParse(state.discountPercentage!)
            : 0,
      });

      //? reset state after a successful upload to database
      state = AddItemState();
    } catch (e) {
      throw Exception("Error saving item:$e");
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }
}
