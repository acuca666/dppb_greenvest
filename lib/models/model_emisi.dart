import 'package:flutter/material.dart';
import 'model_pohon.dart';

class EmissionModel {
  final String id;
  final String category;
  final String activity;
  final double emissionFactor; // kg CO2 per unit
  final String unit;
  final String icon;
  final String description;

  EmissionModel({
    required this.id,
    required this.category,
    required this.activity,
    required this.emissionFactor,
    required this.unit,
    required this.icon,
    required this.description,
  });

  factory EmissionModel.fromJson(Map<String, dynamic> json) {
    return EmissionModel(
      id: json['id'] ?? '',
      category: json['category'] ?? '',
      activity: json['activity'] ?? '',
      emissionFactor: (json['emission_factor'] ?? 0).toDouble(),
      unit: json['unit'] ?? '',
      icon: json['icon'] ?? '',
      description: json['description'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'category': category,
      'activity': activity,
      'emission_factor': emissionFactor,
      'unit': unit,
      'icon': icon,
      'description': description,
    };
  }
}

class UserEmission {
  final String activityId;
  final double amount;
  final double totalEmission;
  final DateTime date;

  UserEmission({
    required this.activityId,
    required this.amount,
    required this.totalEmission,
    required this.date,
  });

  factory UserEmission.fromJson(Map<String, dynamic> json) {
    return UserEmission(
      activityId: json['activity_id'] ?? '',
      amount: (json['amount'] ?? 0).toDouble(),
      totalEmission: (json['total_emission'] ?? 0).toDouble(),
      date: DateTime.parse(json['date'] ?? DateTime.now().toIso8601String()),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'activity_id': activityId,
      'amount': amount,
      'total_emission': totalEmission,
      'date': date.toIso8601String(),
    };
  }
}

class EmissionCategory {
  final String id;
  final String name;
  final String icon;
  final Color color;
  final String description;

  EmissionCategory({
    required this.id,
    required this.name,
    required this.icon,
    required this.color,
    required this.description,
  });
}

class EmissionResult {
  final double totalEmission;
  final List<TreeRecommendation> recommendedTrees;
  final String advice;
  final int treesNeeded;

  EmissionResult({
    required this.totalEmission,
    required this.recommendedTrees,
    required this.advice,
    required this.treesNeeded,
  });
}

class TreeRecommendation {
  final TreeModel tree;
  final int quantity;
  final double absorptionCapacity;
  final String reason;

  TreeRecommendation({
    required this.tree,
    required this.quantity,
    required this.absorptionCapacity,
    required this.reason,
  });
}