import 'package:ek_shathe_mobile/features/expenses/data/models/expense_dto.dart';
import 'package:material_ui/material_ui.dart';

/// Icon + accent colour for an expense, guessed from its category/title.
class ExpenseVisual {
  const ExpenseVisual(this.icon, this.color);
  final IconData icon;
  final Color color;
}

ExpenseVisual expenseVisualFor(ExpenseDto expense) {
  final text = '${expense.category ?? ''} ${expense.title}'.toLowerCase();
  bool has(List<String> words) => words.any(text.contains);

  if (has(['hotel', 'stay', 'room', 'resort', 'lodge', 'hostel', 'cottage'])) {
    return const ExpenseVisual(Icons.hotel_rounded, Color(0xFF7C4DFF));
  }
  if (has(['flight', 'air', 'plane'])) {
    return const ExpenseVisual(Icons.flight_rounded, Color(0xFF0091EA));
  }
  if (has([
    'ride',
    'taxi',
    'uber',
    'pathao',
    'cng',
    'car',
    'bus',
    'train',
    'fuel',
    'transport',
    'boat',
    'launch',
    'rickshaw',
  ])) {
    return const ExpenseVisual(Icons.directions_car_rounded, Color(0xFF00897B));
  }
  if (has([
    'food',
    'lunch',
    'dinner',
    'breakfast',
    'restaurant',
    'snack',
    'tea',
    'coffee',
    'meal',
    'drink',
  ])) {
    return const ExpenseVisual(Icons.restaurant_rounded, Color(0xFFFF7900));
  }
  if (has(['ticket', 'entry', 'tour', 'guide', 'park', 'museum'])) {
    return const ExpenseVisual(
      Icons.confirmation_number_rounded,
      Color(0xFFD81B60),
    );
  }
  if (has(['shop', 'gift', 'souvenir', 'market'])) {
    return const ExpenseVisual(Icons.shopping_bag_rounded, Color(0xFF6D4C41));
  }
  return const ExpenseVisual(Icons.receipt_long_rounded, Color(0xFF3949AB));
}
