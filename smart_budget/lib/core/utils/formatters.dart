class Formatters {
  /// 1250000 -> "Rp 1.250.000"
  static String rupiah(num value) {
    final s = value.abs().round().toString();
    final buf = StringBuffer();
    for (var i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) buf.write('.');
      buf.write(s[i]);
    }
    return '${value < 0 ? '-' : ''}Rp $buf';
  }

  static const _months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'Mei', 'Jun',
    'Jul', 'Agu', 'Sep', 'Okt', 'Nov', 'Des'
  ];

  static String shortDate(DateTime d) => '${d.day} ${_months[d.month - 1]}';
}
