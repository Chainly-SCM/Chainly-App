import 'package:chainly/feature/Supplies/data/models/material_model.dart';
import 'package:flutter/material.dart';

class CarbonFootprintResponse {
  final int totalCount;
  final int pageNumber;
  final int pageSize;
  final int totalPages;
  final List<MaterialModel> items;

  CarbonFootprintResponse({
    required this.totalCount,
    required this.pageNumber,
    required this.pageSize,
    required this.totalPages,
    required this.items,
  });

  factory CarbonFootprintResponse.fromJson(Map<String, dynamic> json) {
    return CarbonFootprintResponse(
      totalCount: json['totalCount'] ?? 0,
      pageNumber: json['pageNumber'] ?? 0,
      pageSize: json['pageSize'] ?? 0,
      totalPages: json['totalPages'] ?? 0,
      items: (json['item'] as List<dynamic>?)
          ?.map((itemJson) => MaterialModel.fromJson(itemJson))
          .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'totalCount': totalCount,
      'pageNumber': pageNumber,
      'pageSize': pageSize,
      'totalPages': totalPages,
      'item': items.map((item) => item.toJson()).toList(),
    };
  }
}




//==================Supplier model============//
class Supplier {
  final int id;
  final String name;
  final String carbonFootprint;

  Supplier({
    required this.id,
    required this.name,
    required this.carbonFootprint,
  });

  factory Supplier.fromJson(Map<String, dynamic> json) {
    return Supplier(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      carbonFootprint: json['carbonFootprint'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'carbonFootprint': carbonFootprint,
    };
  }
}