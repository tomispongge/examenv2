import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:examenv2/models/category.dart';

class CategoryService extends ChangeNotifier {
  final String _user = 'test';
  final String _pass = 'test2023';
  final String _baseUrl = '143.198.118.203:8100';

  List<ListadoCat> categories = [];
  ListadoCat? SelectCategory;
  bool isEditCreate = true;
  bool isLoading = true;

  CategoryService() {
    loadCategory();
  }

  Future loadCategory() async {
    isLoading = true;
    notifyListeners();
    final url = Uri.http(_baseUrl, 'ejemplos/category_list_rest/');
    String basicAuth = 'Basic ${base64Encode(utf8.encode('$_user:$_pass'))}';
    final response = await http.get(url, headers: {'authorization': basicAuth});
    print(response.body);
    final categoryMap = Category.fromJson(response.body);
    categories = categoryMap.listadoCat;
    isLoading = false;
    notifyListeners();
  }

  Future editOrCreateCategory(ListadoCat category) async {
    isEditCreate = true;
    notifyListeners();
    if (category.categoryId == 0) {
      await this.addCategory(category);
    } else {
      await this.updateCategory(category);
    }
    isEditCreate = false;
    notifyListeners();
  }

  Future updateCategory(ListadoCat category) async {
    final url = Uri.http(_baseUrl, 'ejemplos/category_list_rest/');
    String basicAuth = 'Basic ${base64Encode(utf8.encode('$_user:$_pass'))}';
    final response = await http.post(
      url,
      body: category.toJson(),
      headers: {
        'authorization': basicAuth,
        'Content-Type': 'application/json; charset=UTF-8',
      },
    );
    final decodeResp = response.body;
    print(decodeResp);

    final index = categories.indexWhere(
      (element) => element.categoryId == category.categoryId,
    );
    categories[index] = category;
    return "";
  }

  Future addCategory(ListadoCat category) async {
    final url = Uri.http(_baseUrl, 'ejemplos/category_add_rest/');
    String basicAuth = 'Basic ${base64Encode(utf8.encode('$_user:$_pass'))}';
    final response = await http.post(
      url,
      body: category.toJson(),
      headers: {
        'authorization': basicAuth,
        'Content-Type': 'application/json; charset=UTF-8',
      },
    );
    final decodeResp = response.body;
    print(decodeResp);

    this.categories.add(category);
    return '';
  }

  Future deleteCategory(ListadoCat category, BuildContext context) async {
    final url = Uri.http(_baseUrl, 'ejemplos/category_del_rest/');
    String basicAuth = 'Basic ${base64Encode(utf8.encode('$_user:$_pass'))}';
    final response = await http.post(
      url,
      body: category.toJson(),
      headers: {
        'authorization': basicAuth,
        'Content-Type': 'application/json; charset=UTF-8',
      },
    );
    final decodeResp = response.body;
    print(decodeResp);

    this.categories.clear();
    loadCategory();
    Navigator.of(context).pushNamed('list_category');
    return '';
  }
}
