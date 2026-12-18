/// BDT display helpers. API amounts are integer poisha as strings.
String poishaToBdtLabel(String poisha) {
  final value = BigInt.tryParse(poisha) ?? BigInt.zero;
  final negative = value < BigInt.zero;
  final abs = negative ? -value : value;
  final whole = abs ~/ BigInt.from(100);
  final frac = (abs % BigInt.from(100)).toInt().toString().padLeft(2, '0');
  final label = '$whole.$frac';
  return negative ? '-৳$label' : '৳$label';
}

/// Parse a BDT decimal string (e.g. "123.45" or "123") into poisha string.
String? bdtToPoisha(String input) {
  final trimmed = input.trim();
  if (trimmed.isEmpty) return null;
  final negative = trimmed.startsWith('-');
  final raw = negative ? trimmed.substring(1).trim() : trimmed;
  final parts = raw.split('.');
  if (parts.length > 2) return null;
  final whole = parts[0];
  if (whole.isEmpty || int.tryParse(whole) == null) return null;
  var frac = parts.length == 2 ? parts[1] : '0';
  if (frac.length > 2) return null;
  if (frac.isEmpty) frac = '0';
  frac = frac.padRight(2, '0');
  final poisha = BigInt.parse(whole) * BigInt.from(100) + BigInt.parse(frac);
  if (poisha == BigInt.zero && !negative) return null;
  return negative ? '-$poisha' : poisha.toString();
}

String? bdtToPositivePoisha(String input) {
  final poisha = bdtToPoisha(input);
  if (poisha == null || poisha.startsWith('-') || poisha == '0') return null;
  return poisha;
}

/// Like [poishaToBdtLabel] but with thousands separators (e.g. ৳12,500.00).
/// Pass [absolute] to drop the sign.
String poishaToBdtDisplay(String poisha, {bool absolute = false}) {
  final value = BigInt.tryParse(poisha) ?? BigInt.zero;
  final negative = value < BigInt.zero && !absolute;
  final abs = value < BigInt.zero ? -value : value;
  final whole = (abs ~/ BigInt.from(100)).toString();
  final frac = (abs % BigInt.from(100)).toInt().toString().padLeft(2, '0');
  final grouped = whole.replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
    (_) => ',',
  );
  return '${negative ? '-' : ''}৳$grouped.$frac';
}
