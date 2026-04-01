import 'package:equatable/equatable.dart';

class Reward extends Equatable {
  final String id;
  final String name;
  final int pointsRequired;
  final String imageUrl;

  const Reward({
    required this.id,
    required this.name,
    required this.pointsRequired,
    required this.imageUrl,
  });

  @override
  List<Object> get props => [id, name, pointsRequired, imageUrl];
}
