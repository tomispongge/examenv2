import 'dart:convert';

class Product {
  Product({required this.listadoProd});

  List<ListadoProd> listadoProd;

  factory Product.fromJson(String str) => Product.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory Product.fromMap(Map<String, dynamic> json) => Product(
    listadoProd: List<ListadoProd>.from(
      json["ListadoProd"].map((x) => ListadoProd.fromMap(x)),
    ),
  );

  Map<String, dynamic> toMap() => {
    "ListadoProd": List<dynamic>.from(listadoProd.map((x) => x.toMap())),
  };
}

class ListadoProd {
  ListadoProd({
    required this.productId,
    required this.productName,
    required this.productPrice,
    required this.productImage,
    required this.productState,
  });

  int productId;
  String productName;
  int productPrice;
  String productImage;
  String productState;

  factory ListadoProd.fromJson(String str) =>
      ListadoProd.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory ListadoProd.fromMap(Map<String, dynamic> json) => ListadoProd(
    productId: json["product_id"],
    productName: json["product_name"],
    productPrice: json["product_price"],
    productImage: json["product_image"],
    productState: json["product_state"],
  );

  Map<String, dynamic> toMap() => {
    "product_id": productId,
    "product_name": productName,
    "product_price": productPrice,
    "product_image": productImage,
    "product_state": productState,
  };

  ListadoProd copy() => ListadoProd(
    productId: productId,
    productName: productName,
    productPrice: productPrice,
    productImage: productImage,
    productState: productState,
  );
}
