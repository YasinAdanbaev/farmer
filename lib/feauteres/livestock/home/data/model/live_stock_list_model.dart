class LiveStockListModel {
  const LiveStockListModel({
    required this.categoryId,
    required this.liveStockId,
    required this.liveStockName,
    required this.ageId,
    required this.amount,
  });
  final int categoryId;
  final int liveStockId;
  final String liveStockName;
  final int ageId;
  final int amount;
}
