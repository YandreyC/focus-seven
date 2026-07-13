import 'package:hive/hive.dart';

part 'enums.g.dart';

/// Enum para definir los niveles de prioridad de una tarea.
@HiveType(typeId: 1)
enum TaskPriority {
  /// Urgencia Alta
  @HiveField(0)
  alta,

  /// Urgencia Media
  @HiveField(1)
  media,

  /// Urgencia Baja
  @HiveField(2)
  baja,
}
