class PointsTask {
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

  const PointsTask({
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
}
