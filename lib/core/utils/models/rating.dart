import 'package:hive/hive.dart';
part 'rating.g.dart';

@HiveType(typeId: 2)
class Rating extends HiveObject {
  @HiveField(0)
  final double rate;
  @HiveField(1)
  final int count;

  Rating({required this.rate, required this.count});

  factory Rating.fromJson(Map<String, dynamic> json) {
    return Rating(
      rate: (json['rate'] ?? 0.0).toDouble(),
      count: (json['count'] ?? 0).toInt(),
    );
  }
}
