import 'package:examenv2/servicios/provider_service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:examenv2/models/prov.dart';
import 'package:examenv2/widgets/widgets.dart';
import '../../servicios/services.dart';
import 'package:examenv2/screens/screens.dart';

class ListProvScreen extends StatelessWidget {
  const ListProvScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final provService = Provider.of<ProvService>(context);
    if (provService.isLoading) return Loadingscreen();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Listado de proveedores'),
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: provService.providers.length,
        itemBuilder: (BuildContext context, index) => GestureDetector(
          onTap: () {
            provService.SelectProv = provService.providers[index].copy();
            Navigator.pushNamed(context, 'edit_prov');
          },
          child: CardProv(prov: provService.providers[index]),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () {
          provService.SelectProv = ListadoProv(
            provId: 0,
            provName: '',
            provLastName: '',
            provMail: '',
            provState: '',
          );
          Navigator.pushNamed(context, 'edit_prov');
        },
      ),
    );
  }
}
