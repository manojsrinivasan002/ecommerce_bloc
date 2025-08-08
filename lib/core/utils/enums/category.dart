import 'package:hive/hive.dart';
part 'category.g.dart';

@HiveType(typeId: 1)
enum Category {
  @HiveField(0)
  men,
  @HiveField(1)
  women,
  @HiveField(2)
  jewelery,
  @HiveField(3)
  electronics,
}
