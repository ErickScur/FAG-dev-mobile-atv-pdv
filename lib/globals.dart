import 'package:flutter/material.dart';
import 'package:pdv/models/product.dart';
import 'package:uuid/uuid.dart';

ValueNotifier<Map<String, Product>>
products = ValueNotifier<Map<String, Product>>(() {
  final product1Id = Uuid().v4();
  final product2Id = Uuid().v4();
  return {
    product1Id: Product(
      id: product1Id,
      name: "teste",
      description: "teste",
      imageUrl:
          "https://cdn.pixabay.com/photo/2016/11/21/06/53/beautiful-natural-image-1844362_640.jpg",
      value: 12.5,
    ),
    product2Id: Product(
      id: product2Id,
      name: "teste",
      description: "teste",
      imageUrl:
          "https://cdn.pixabay.com/photo/2016/11/21/06/53/beautiful-natural-image-1844362_640.jpg",
      value: 12.5,
    ),
  };
}());

ValueNotifier<Map<String, int>> cart = ValueNotifier<Map<String, int>>({});
