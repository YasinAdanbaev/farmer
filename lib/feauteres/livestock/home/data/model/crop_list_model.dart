class CropListModel {
  const CropListModel({
    this.categoryId,
    required this.cropId,
    required this.amount,
  });
  final String? categoryId;
  final String cropId;
  final double amount;
}
