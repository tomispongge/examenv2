import 'package:examenv2/models/prov.dart';
import 'package:flutter/material.dart';
import 'package:examenv2/widgets/provider/detail_prov.dart';

class CardProv extends StatelessWidget {
  final ListadoProv prov;
  const CardProv({super.key, required this.prov});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        margin: const EdgeInsets.only(top: 30, bottom: 10),
        width: double.infinity,
        decoration: _cardDecorations(),
        child: Stack(
          alignment: Alignment.bottomLeft,
          children: [
            DetailProv(
              provName: prov.provName + prov.provLastName + prov.provMail,
            ),
          ],
        ),
      ),
    );
  }
}

BoxDecoration _cardDecorations() => BoxDecoration(
  color: Colors.white,
  borderRadius: BorderRadius.circular(25),
  boxShadow: const [
    BoxShadow(color: Colors.black, offset: Offset(0, 5), blurRadius: 10),
  ],
);
