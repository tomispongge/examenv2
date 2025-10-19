import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:examenv2/models/prov.dart';

class ProvService extends ChangeNotifier {
  final String _user = 'test';
  final String _pass = 'test2023';
  final String _baseUrl = '143.198.118.203:8100';

  List<ListadoProv> providers = [];
  ListadoProv? SelectProv;
  bool isEditCreate = true;
  bool isLoading = true;

  ProvService() {
    loadProv();
  }

  Future loadProv() async {
    isLoading = true;
    notifyListeners();
    final url = Uri.http(_baseUrl, 'ejemplos/provider_list_rest/');
    String basicAuth = 'Basic ${base64Encode(utf8.encode('$_user:$_pass'))}';
    final response = await http.get(url, headers: {'authorization': basicAuth});
    print(response.body);
    final provMap = Prov.fromJson(response.body);
    providers = provMap.listadoProv;
    isLoading = false;
    notifyListeners();
  }

  Future editOrCreateProv(ListadoProv prov) async {
    isEditCreate = true;
    notifyListeners();
    if (prov.provId == 0) {
      await this.addProv(prov);
    } else {
      await this.updateProv(prov);
    }
    isEditCreate = false;
    notifyListeners();
  }

  Future updateProv(ListadoProv prov) async {
    final url = Uri.http(_baseUrl, 'ejemplos/provider_list_rest/');
    String basicAuth = 'Basic ${base64Encode(utf8.encode('$_user:$_pass'))}';
    final response = await http.post(
      url,
      body: prov.toJson(),
      headers: {
        'authorization': basicAuth,
        'Content-Type': 'application/json; charset=UTF-8',
      },
    );
    final decodeResp = response.body;
    print(decodeResp);

    final index = providers.indexWhere(
      (element) => element.provId == prov.provId,
    );
    providers[index] = prov;
    return "";
  }

  Future addProv(ListadoProv prov) async {
    final url = Uri.http(_baseUrl, 'ejemplos/provider_add_rest/');
    String basicAuth = 'Basic ${base64Encode(utf8.encode('$_user:$_pass'))}';
    final response = await http.post(
      url,
      body: prov.toJson(),
      headers: {
        'authorization': basicAuth,
        'Content-Type': 'application/json; charset=UTF-8',
      },
    );
    final decodeResp = response.body;
    print(decodeResp);

    this.providers.add(prov);
    return '';
  }

  Future deleteProv(ListadoProv prov, BuildContext context) async {
    final url = Uri.http(_baseUrl, 'ejemplos/provider_del_rest/');
    String basicAuth = 'Basic ${base64Encode(utf8.encode('$_user:$_pass'))}';
    final response = await http.post(
      url,
      body: prov.toJson(),
      headers: {
        'authorization': basicAuth,
        'Content-Type': 'application/json; charset=UTF-8',
      },
    );
    final decodeResp = response.body;
    print(decodeResp);

    this.providers.clear();
    loadProv();
    Navigator.of(context).pushNamed('list_provider');
    return '';
  }
}
