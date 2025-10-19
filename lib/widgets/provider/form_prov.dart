import 'package:flutter/material.dart';
import 'package:examenv2/provider/prov_form_provider.dart';
import 'package:provider/provider.dart';
import '../../ui/input_decoration.dart';

class FormProv extends StatelessWidget {
  const FormProv({super.key});

  @override
  Widget build(BuildContext context) {
    final provForm = Provider.of<ProvFormProvider>(context);
    final prov = provForm.prov;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        width: double.infinity,
        decoration: _createDecoration(),
        child: Form(
          key: provForm.formkey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Column(
            children: [
              TextFormField(
                initialValue: prov.provName,
                onChanged: (value) => prov.provName = value,
                validator: (value) {
                  if (value == null || value.length < 1) {
                    return 'El nombre es obligatorio';
                  }
                },
                decoration: InputDecorations.authInputDecoration(
                  hinText: 'Nombre del proveedor',
                  labelText: 'Nombre',
                ),
              ),
              TextFormField(
                initialValue: prov.provLastName,
                onChanged: (value) => prov.provLastName = value,
                validator: (value) {
                  if (value == null || value.length < 1) {
                    return 'El apellido es obligatorio';
                  }
                },
                decoration: InputDecorations.authInputDecoration(
                  hinText: 'Apellido del proveedor',
                  labelText: 'Apellido',
                ),
              ),
              TextFormField(
                initialValue: prov.provMail,
                onChanged: (value) => prov.provMail = value,
                validator: (value) {
                  if (value == null || value.length < 1) {
                    return 'El correo es obligatorio';
                  }
                },
                decoration: InputDecorations.authInputDecoration(
                  hinText: 'Correo del proveedor',
                  labelText: 'Correo',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

BoxDecoration _createDecoration() => const BoxDecoration(
  color: Colors.white,
  borderRadius: BorderRadius.only(
    bottomLeft: Radius.circular(25),
    bottomRight: Radius.circular(25),
  ),
  boxShadow: [
    BoxShadow(color: Colors.black, offset: Offset(0, 5), blurRadius: 10),
  ],
);
