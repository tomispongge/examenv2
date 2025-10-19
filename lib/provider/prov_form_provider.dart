import 'package:flutter/material.dart';
import '../models/prov.dart';

class ProvFormProvider extends ChangeNotifier {
  GlobalKey<FormState> formkey = new GlobalKey<FormState>();
  ListadoProv prov;
  ProvFormProvider(this.prov);

  bool isValidForm() {
    return formkey.currentState?.validate() ?? false;
  }
}
