import 'package:hive/hive.dart';

part 'pantry_item.g.dart';

@HiveType(typeId: 0)
class PantryItem extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String barcode;

  @HiveField(2)
  String name;

  @HiveField(3)
  String category;

  @HiveField(4)
  int quantity;

  @HiveField(5)
  DateTime expirationDate;

  @HiveField(6)
  String notes;

  @HiveField(7)
  DateTime dateAdded;

  PantryItem({
    required this.id,
    required this.barcode,
    required this.name,
    required this.category,
    required this.quantity,
    required this.expirationDate,
    required this.notes,
    required this.dateAdded,
  });
}
