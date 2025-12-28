import 'package:equatable/equatable.dart';

class ServiceEntity extends Equatable {
  final int id;
  final String name;
  final String description;
  final double price;
  final bool isActive;
  final DateTime createdAt;

  const ServiceEntity({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.isActive,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [id, name, description, price, isActive, createdAt];
}