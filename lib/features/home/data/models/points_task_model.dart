import 'package:equatable/equatable.dart';

class PointsTaskModel extends Equatable {
  final String id;
  final String taskName;
  final String description;
  final String categoryId;
  final String categoryName;
  final String platformLogoUrl;
  final int pointsReward;
  final int availableStock;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? expirationTime;

  const PointsTaskModel({
    required this.id,
    required this.taskName,
    required this.description,
    required this.categoryId,
    required this.categoryName,
    required this.platformLogoUrl,
    required this.pointsReward,
    required this.availableStock,
    required this.createdAt,
    required this.updatedAt,
    this.expirationTime,
  });

  factory PointsTaskModel.fromJson(Map<String, dynamic> json) {
    return PointsTaskModel(
      id: json['id'],
      taskName: json['task_name'],
      description: json['description'],
      categoryId: json['category_id'],
      categoryName: json['category_name'],
      platformLogoUrl: json['platform_logo_url'],
      pointsReward: json['points_reward'],
      availableStock: json['available_stock'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
      expirationTime: json['expiration_time'] != null
          ? DateTime.parse(json['expiration_time'])
          : null,
    );
  }

  @override
  List<Object?> get props => [
    id,
    taskName,
    description,
    categoryId,
    categoryName,
    platformLogoUrl,
    pointsReward,
    availableStock,
    createdAt,
    updatedAt,
    expirationTime,
  ];
}
