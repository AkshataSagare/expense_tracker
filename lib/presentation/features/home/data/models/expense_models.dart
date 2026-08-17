import 'package:flutter/material.dart';

class ExpenseDisplayModel {
  final String title;
  final String formattedDateTime;
  final IconData icon;

  const ExpenseDisplayModel({
    required this.title,
    required this.formattedDateTime,
    required this.icon,
  });
}