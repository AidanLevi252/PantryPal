import 'package:flutter/material.dart';
import '../models/pantry_item.dart';

class PantryCard extends StatelessWidget {
  final PantryItem item;
  final VoidCallback onDelete;

  const PantryCard({super.key, required this.item, required this.onDelete});

  bool get isExpiringSoon {
    final diff = item.expirationDate.difference(DateTime.now()).inDays;
    return diff >= 0 && diff <= 7;
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        title: Text(item.name),
        subtitle: Text("${item.category} • Qty: ${item.quantity}"),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (isExpiringSoon) const Icon(Icons.warning, color: Colors.orange),
            IconButton(icon: const Icon(Icons.delete), onPressed: onDelete),
          ],
        ),
      ),
    );
  }
}
