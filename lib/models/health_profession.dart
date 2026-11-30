/// Profesión del profesional de la salud (`users.profession`).
///
/// `null` en base de datos = usuario anterior a la columna = medicina.
enum HealthProfession {
  MEDICINE,
  NURSING,
  NURSING_ASSISTANT,
  PSYCHOLOGY,
  DENTISTRY,
}

extension HealthProfessionX on HealthProfession {
  /// Etiqueta visible en español (Colombia).
  String get label {
    switch (this) {
      case HealthProfession.MEDICINE:
        return 'Medicina';
      case HealthProfession.NURSING:
        return 'Enfermería';
      case HealthProfession.NURSING_ASSISTANT:
        return 'Auxiliar de enfermería';
      case HealthProfession.PSYCHOLOGY:
        return 'Psicología';
      case HealthProfession.DENTISTRY:
        return 'Odontología';
    }
  }

  /// Valor guardado en `users.profession`.
  String get value => name;
}

/// Convierte el valor de base de datos en [HealthProfession].
/// Devuelve `null` para valores nulos o desconocidos.
HealthProfession? healthProfessionFromString(String? text) {
  if (text == null || text.trim().isEmpty) return null;
  final upper = text.trim().toUpperCase();
  for (final p in HealthProfession.values) {
    if (p.name == upper) return p;
  }
  return null;
}

/// Etiqueta de la profesión; los usuarios sin profesión (legado) son medicina.
String healthProfessionLabel(HealthProfession? profession) =>
    (profession ?? HealthProfession.MEDICINE).label;
