import 'dart:convert';

/// Código de país de la tabla SISPRO "Pais" (ISO 3166-1 numérico): siempre
/// texto de 3 dígitos con ceros a la izquierda (Brasil "076", Colombia "170").
/// Acepta el valor viejo como entero (76) mientras la base migra a texto.
String normalizeCountryCode(dynamic value) {
  final raw = (value ?? '').toString().trim();
  if (raw.isEmpty) return '';
  return RegExp(r'^\d{1,3}$').hasMatch(raw) ? raw.padLeft(3, '0') : raw;
}

class CountryModel {
    final String tabla;
    /// Código de 3 dígitos ("076"). Ver [normalizeCountryCode].
    final String codigo;
    final String nombre;
    final dynamic descripcion;
    final String habilitado;
    final dynamic aplicacion;
    final bool isStandardGel;
    final bool isStandardMsps;
    final dynamic valorRegistro;
    final dynamic usuarioResponsable;
    final String fechaActualizacion;
    final dynamic isPublicPrivate;

    CountryModel({
        required this.tabla,
        required this.codigo,
        required this.nombre,
        required this.descripcion,
        required this.habilitado,
        required this.aplicacion,
        required this.isStandardGel,
        required this.isStandardMsps,
        required this.valorRegistro,
        required this.usuarioResponsable,
        required this.fechaActualizacion,
        required this.isPublicPrivate,
    });

    CountryModel copyWith({
        String? tabla,
        String? codigo,
        String? nombre,
        dynamic descripcion,
        String? habilitado,
        dynamic aplicacion,
        bool? isStandardGel,
        bool? isStandardMsps,
        dynamic valorRegistro,
        dynamic usuarioResponsable,
        String? fechaActualizacion,
        dynamic isPublicPrivate,
    }) => 
        CountryModel(
            tabla: tabla ?? this.tabla,
            codigo: codigo ?? this.codigo,
            nombre: nombre ?? this.nombre,
            descripcion: descripcion ?? this.descripcion,
            habilitado: habilitado ?? this.habilitado,
            aplicacion: aplicacion ?? this.aplicacion,
            isStandardGel: isStandardGel ?? this.isStandardGel,
            isStandardMsps: isStandardMsps ?? this.isStandardMsps,
            valorRegistro: valorRegistro ?? this.valorRegistro,
            usuarioResponsable: usuarioResponsable ?? this.usuarioResponsable,
            fechaActualizacion: fechaActualizacion ?? this.fechaActualizacion,
            isPublicPrivate: isPublicPrivate ?? this.isPublicPrivate,
        );

    factory CountryModel.fromRawJson(String str) => CountryModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory CountryModel.fromJson(Map<String, dynamic> json) => CountryModel(
        tabla: json["Tabla"],
        codigo: normalizeCountryCode(json["Codigo"]),
        nombre: json["Nombre"],
        descripcion: json["Descripcion"],
        habilitado: json["Habilitado"],
        aplicacion: json["Aplicacion"],
        isStandardGel: json["IsStandardGEL"],
        isStandardMsps: json["IsStandardMSPS"],
        valorRegistro: json["ValorRegistro"],
        usuarioResponsable: json["UsuarioResponsable"],
        fechaActualizacion: json["Fecha_Actualizacion"],
        isPublicPrivate: json["IsPublicPrivate"],
    );

    Map<String, dynamic> toJson() => {
        "Tabla": tabla,
        "Codigo": codigo,
        "Nombre": nombre,
        "Descripcion": descripcion,
        "Habilitado": habilitado,
        "Aplicacion": aplicacion,
        "IsStandardGEL": isStandardGel,
        "IsStandardMSPS": isStandardMsps,
        "ValorRegistro": valorRegistro,
        "UsuarioResponsable": usuarioResponsable,
        "Fecha_Actualizacion": fechaActualizacion,
        "IsPublicPrivate": isPublicPrivate,
    };
}
