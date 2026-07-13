import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../../core/constants/enums.dart';

part 'task_model.g.dart';

/// [TaskModel] representa una única tarea en la aplicación Focus7.
@HiveType(typeId: 0)
class TaskModel extends HiveObject {
  @HiveField(0)
  final String id;
  
  @HiveField(1)
  final String title;
  
  /// Representa el día de la semana (1 = Lunes, 7 = Domingo).
  @HiveField(2)
  final int dayOfWeek;
  
  @HiveField(3)
  final TaskPriority priority;
  
  @HiveField(4)
  final bool isCompleted;

  @HiveField(5)
  final String description;

  @HiveField(6)
  final int? startHour;

  @HiveField(7)
  final int? startMinute;

  @HiveField(8)
  final int? endHour;

  @HiveField(9)
  final int? endMinute;

  TaskModel({
    required this.id,
    required this.title,
    required this.dayOfWeek,
    required this.priority,
    this.isCompleted = false,
    this.description = '',
    this.startHour,
    this.startMinute,
    this.endHour,
    this.endMinute,
  });

  TimeOfDay? get startTime => startHour != null && startMinute != null 
      ? TimeOfDay(hour: startHour!, minute: startMinute!) 
      : null;

  TimeOfDay? get endTime => endHour != null && endMinute != null 
      ? TimeOfDay(hour: endHour!, minute: endMinute!) 
      : null;

  /// Crea una copia del [TaskModel] actual con campos actualizados.
  TaskModel copyWith({
    String? id,
    String? title,
    int? dayOfWeek,
    TaskPriority? priority,
    bool? isCompleted,
    String? description,
    int? startHour,
    int? startMinute,
    int? endHour,
    int? endMinute,
    bool clearStartTime = false,
    bool clearEndTime = false,
  }) {
    return TaskModel(
      id: id ?? this.id,
      title: title ?? this.title,
      dayOfWeek: dayOfWeek ?? this.dayOfWeek,
      priority: priority ?? this.priority,
      isCompleted: isCompleted ?? this.isCompleted,
      description: description ?? this.description,
      startHour: clearStartTime ? null : (startHour ?? this.startHour),
      startMinute: clearStartTime ? null : (startMinute ?? this.startMinute),
      endHour: clearEndTime ? null : (endHour ?? this.endHour),
      endMinute: clearEndTime ? null : (endMinute ?? this.endMinute),
    );
  }

  /// Convierte el modelo a un mapa JSON.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'dayOfWeek': dayOfWeek,
      'priority': priority.index,
      'isCompleted': isCompleted,
      'description': description,
      'startHour': startHour,
      'startMinute': startMinute,
      'endHour': endHour,
      'endMinute': endMinute,
    };
  }

  /// Crea un modelo desde un mapa JSON.
  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
      id: json['id'] as String,
      title: json['title'] as String,
      dayOfWeek: json['dayOfWeek'] as int,
      priority: TaskPriority.values[json['priority'] as int],
      isCompleted: json['isCompleted'] as bool,
      description: json['description'] as String? ?? '',
      startHour: json['startHour'] as int?,
      startMinute: json['startMinute'] as int?,
      endHour: json['endHour'] as int?,
      endMinute: json['endMinute'] as int?,
    );
  }
}
