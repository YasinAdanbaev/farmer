class CropListModel {
  const CropListModel({
    required this.categoryId,
    required this.cropId,
    required this.cropName,
    required this.amount,
  });
  final int categoryId;
  final int cropId;
  final String cropName;
  final int amount;
}
