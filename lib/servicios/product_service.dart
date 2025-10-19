import 'package:flutter/material.dart';
import 'package:examenv2/models/products.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class ProductService extends ChangeNotifier {
  final String _baseUrl = '143.198.118.203:8100';
  final String _user = 'test';
  final String _pass = 'test2023';

  List<ListadoProd> products = [];
  ListadoProd? SelectProduct;
  bool isEditCreate = true;
  bool isLoading = true;

  ProductService() {
    loadProducts();
  }

  Future loadProducts() async {
    isLoading = true;
    notifyListeners();
    final url = Uri.http(_baseUrl, 'ejemplos/product_list_rest/');
    String basicAuth = 'Basic ' + base64Encode(utf8.encode('$_user:$_pass'));
    final response = await http.get(url, headers: {'authorization': basicAuth});
    print(response.body);
    final productMap = Product.fromJson(response.body);
    products = productMap.listadoProd;
    isLoading = false;
    notifyListeners();
  }

  Future editOrCreateProducts(ListadoProd product) async {
    isEditCreate = true;
    notifyListeners();
    if (product.productId == 0) {
      await this.createProduct(product);
    } else {
      await this.updateProduct(product);
    }
    isEditCreate = false;
    notifyListeners();
  }

  Future updateProduct(ListadoProd product) async {
    final url = Uri.http(_baseUrl, 'ejemplos/product_edit_rest/');
    String basicAuth = 'Basic ' + base64Encode(utf8.encode('$_user:$_pass'));
    final response = await http.post(
      url,
      body: product.toJson(),
      headers: {
        'authorization': basicAuth,
        'Content-Type': 'application/json; charset=UTF-8',
      },
    );
    final decodeResp = response.body;
    print(decodeResp);
    final index = products.indexWhere(
      (element) => element.productId == product.productId,
    );
    products[index] = product;
    return "";
  }

  Future createProduct(ListadoProd product) async {
    final url = Uri.http(_baseUrl, 'ejemplos/product_add_rest/');
    String basicAuth = 'Basic ' + base64Encode(utf8.encode('$_user:$_pass'));
    final response = await http.post(
      url,
      body: product.toJson(),
      headers: {
        'authorization': basicAuth,
        'Content-Type': 'application/json; charset=UTF-8',
      },
    );
    final decodeResp = response.body;
    print(decodeResp);
    this.products.add(product);
    return "";
  }

  Future deleteProduct(ListadoProd product, BuildContext context) async {
    final url = Uri.http(_baseUrl, 'ejemplos/product_del_rest/');
    String basicAuth = 'Basic ' + base64Encode(utf8.encode('$_user:$_pass'));
    final response = await http.post(
      url,
      body: product.toJson(),
      headers: {
        'authorization': basicAuth,
        'Content-Type': 'application/json; charset=UTF-8',
      },
    );
    final decodeResp = response.body;
    print(decodeResp);
    this.products.clear();
    loadProducts();
    Navigator.of(context).pushNamed('list_product');
    return "";
  }
}
