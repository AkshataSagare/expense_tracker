import 'package:flutter/material.dart';

import '../../../../data/models/expense_models.dart';

class DailyExpenseCard extends StatelessWidget {
  final ExpenseDisplayModel expense;

  const DailyExpenseCard({
    super.key,
    required this.expense,
  });

  @override
  Widget build(BuildContext context) {
    // Relying on Theme context instead of hardcoding raw values
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;

    return Card(
      elevation: 1,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.all(12.0), // Simplified padding logic
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Icon(
              expense.icon,
              size: 20,
              color: theme.iconTheme.color ?? Colors.grey[600],
            ),
            const SizedBox(width: 10),
            // Defensive programming: Wrap the column to prevent horizontal overflow bugs
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    expense.title,
                    style: textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w500),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis, // Safe text degradation
                  ),
                  const SizedBox(height: 4),
                  Text(
                    expense.formattedDateTime,
                    style: textTheme.bodySmall?.copyWith(color: Colors.grey[600]),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}