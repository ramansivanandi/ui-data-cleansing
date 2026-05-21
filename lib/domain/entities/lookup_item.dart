class LookupItem {
  final String code;
  final String value;

  const LookupItem({required this.code, required this.value});

  factory LookupItem.fromJson(Map<String, dynamic> json) => LookupItem(
        code: json['code'] as String,
        value: json['value'] as String,
      );
}
