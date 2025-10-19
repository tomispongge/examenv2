import 'package:flutter/material.dart';
import '../models/category.dart';

class CategoryFormProvider extends ChangeNotifier {
  GlobalKey<FormState> formkey = new GlobalKey<FormState>();
  ListadoCat category;
  CategoryFormProvider(this.category);

  bool isValidForm() {
    return formkey.currentState?.validate() ?? false;
  }
}
