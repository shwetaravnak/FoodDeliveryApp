String formatPrice(double value) {
  return 'Rs ${value.toStringAsFixed(2)}';
}

String formatDateTime(DateTime value) {
  final hour = value.hour > 12 ? value.hour - 12 : (value.hour == 0 ? 12 : value.hour);
  final minute = value.minute.toString().padLeft(2, '0');
  final period = value.hour >= 12 ? 'PM' : 'AM';

  return '${value.day}/${value.month}/${value.year} • $hour:$minute $period';
}
