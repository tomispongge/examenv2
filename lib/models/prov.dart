import 'dart:convert';

class Prov {
  Prov({required this.listadoProv});

  List<ListadoProv> listadoProv;

  factory Prov.fromJson(String str) => Prov.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory Prov.fromMap(Map<String, dynamic> json) => Prov(
    listadoProv: List<ListadoProv>.from(
      json["ListadoProv"].map((x) => ListadoProv.fromMap(x)),
    ),
  );

  Map<String, dynamic> toMap() => {
    "ListadoProv": List<dynamic>.from(listadoProv.map((x) => x.toMap())),
  };
}

class ListadoProv {
  ListadoProv({
    required this.provId,
    required this.provName,
    required this.provLastName,
    required this.provMail,
    required this.provState,
  });

  int provId;
  String provName;
  String provLastName;
  String provMail;
  String provState;

  factory ListadoProv.fromJson(String str) =>
      ListadoProv.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory ListadoProv.fromMap(Map<String, dynamic> json) => ListadoProv(
    provId: json["product_id"],
    provName: json["nombre"],
    provLastName: json["apellido"],
    provMail: json["correo@correo.cl"],
    provState: json["prov_state"],
  );

  Map<String, dynamic> toMap() => {
    "prov_id": provId,
    "nombre": provName,
    "apellido": provLastName,
    "correo@correo.cl": provMail,
    "prov_state": provState,
  };

  ListadoProv copy() => ListadoProv(
    provId: provId,
    provName: provName,
    provLastName: provLastName,
    provMail: provMail,
    provState: provState,
  );
}
