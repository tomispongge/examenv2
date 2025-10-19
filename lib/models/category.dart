import 'dart:convert';

class Category {
  Category({required this.listadoCat});

  List<ListadoCat> listadoCat;

  factory Category.fromJson(String str) => Category.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory Category.fromMap(Map<String, dynamic> json) => Category(
    listadoCat: List<ListadoCat>.from(
      json["ListadoCat"].map((x) => ListadoCat.fromMap(x)),
    ),
  );

  Map<String, dynamic> toMap() => {
    "ListadoCat": List<dynamic>.from(listadoCat.map((x) => x.toMap())),
  };
}

class ListadoCat {
  ListadoCat({
    required this.categoryId,
    required this.categoryName,
    required this.categoryState,
  });

  int categoryId;
  String categoryName;
  String categoryState;

  factory ListadoCat.fromJson(String str) =>
      ListadoCat.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory ListadoCat.fromMap(Map<String, dynamic> json) => ListadoCat(
    categoryId: json["category_id"],
    categoryName: json["category_name"],
    categoryState: json["category_state"],
  );

  Map<String, dynamic> toMap() => {
    "category_id": categoryId,
    "category_name": categoryName,
    "category_state": categoryState,
  };

  ListadoCat copy() => ListadoCat(
    categoryId: categoryId,
    categoryName: categoryName,
    categoryState: categoryState,
  );
}
