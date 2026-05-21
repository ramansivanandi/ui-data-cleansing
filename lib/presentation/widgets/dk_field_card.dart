import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import 'dk_bottom_sheet.dart';

class DkTextFieldCard extends StatefulWidget {
  final String label;
  final bool required;
  final String value;
  final ValueChanged<String> onChange;
  final String? placeholder;
  final TextInputType keyboardType;
  final Widget? trailing;

  const DkTextFieldCard({
    super.key,
    required this.label,
    this.required = false,
    required this.value,
    required this.onChange,
    this.placeholder,
    this.keyboardType = TextInputType.text,
    this.trailing,
  });

  @override
  State<DkTextFieldCard> createState() => _DkTextFieldCardState();
}

class _DkTextFieldCardState extends State<DkTextFieldCard> {
  late final TextEditingController _ctrl;
  bool _focused = false;

  @override
  void initState() {
    super.initState();
    _ctrl = TextEditingController(text: widget.value);
  }

  @override
  void didUpdateWidget(DkTextFieldCard old) {
    super.didUpdateWidget(old);
    if (old.value != widget.value && _ctrl.text != widget.value) {
      _ctrl.text = widget.value;
    }
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  bool get _hasValue => _ctrl.text.isNotEmpty || _focused;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minHeight: 60),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border.all(color: AppColors.line),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: SizedBox(
              height: 40,
              child: Stack(
                children: [
                  AnimatedPositioned(
                    duration: const Duration(milliseconds: 150),
                    top: _hasValue ? 2 : 9,
                    left: 0,
                    right: 0,
                    child: Text(
                      widget.required
                          ? '${widget.label} *'
                          : widget.label,
                      style: TextStyle(
                        fontSize: _hasValue ? 11 : 14,
                        fontWeight: FontWeight.w500,
                        color: _hasValue ? AppColors.muted : AppColors.subtle,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Focus(
                      onFocusChange: (f) => setState(() => _focused = f),
                      child: TextField(
                        controller: _ctrl,
                        keyboardType: widget.keyboardType,
                        onChanged: widget.onChange,
                        decoration: InputDecoration(
                          isDense: true,
                          contentPadding: EdgeInsets.zero,
                          border: InputBorder.none,
                          hintText: _focused ? widget.placeholder : null,
                          hintStyle: const TextStyle(color: AppColors.subtle),
                        ),
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          color: AppColors.ink,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (widget.trailing != null) ...[
            const SizedBox(width: 8),
            widget.trailing!,
          ],
        ],
      ),
    );
  }
}

class DkDateFieldCard extends StatefulWidget {
  final String label;
  final bool required;
  final String value;
  final ValueChanged<String> onChange;

  const DkDateFieldCard({
    super.key,
    required this.label,
    this.required = false,
    required this.value,
    required this.onChange,
  });

  @override
  State<DkDateFieldCard> createState() => _DkDateFieldCardState();
}

class _DkDateFieldCardState extends State<DkDateFieldCard> {
  Future<void> _pick() async {
    final initial = _parseDate(widget.value) ?? DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(1920),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      widget.onChange(
          '${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}');
    }
  }

  DateTime? _parseDate(String v) {
    try {
      final parts = v.split('-');
      if (parts.length == 3) {
        return DateTime(int.parse(parts[0]), int.parse(parts[1]), int.parse(parts[2]));
      }
    } catch (_) {}
    return null;
  }

  String _display(String v) {
    final d = _parseDate(v);
    if (d == null) return '';
    return '${d.year}/${d.month.toString().padLeft(2, '0')}/${d.day.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final hasValue = widget.value.isNotEmpty;
    return GestureDetector(
      onTap: _pick,
      child: Container(
        constraints: const BoxConstraints(minHeight: 60),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: AppColors.surface,
          border: Border.all(color: AppColors.line),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (hasValue) ...[
                    Text(
                      widget.required ? '${widget.label} *' : widget.label,
                      style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                          color: AppColors.muted),
                    ),
                    const SizedBox(height: 3),
                    Text(_display(widget.value),
                        style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                            color: AppColors.ink)),
                  ] else
                    Text(
                      widget.required ? '${widget.label} *' : widget.label,
                      style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: AppColors.subtle),
                    ),
                ],
              ),
            ),
            const Icon(Icons.calendar_today_outlined,
                color: AppColors.muted, size: 18),
          ],
        ),
      ),
    );
  }
}

class DkSelectFieldCard extends StatelessWidget {
  final String label;
  final bool required;
  final String value;
  final List<String> options;
  final ValueChanged<String> onChange;

  const DkSelectFieldCard({
    super.key,
    required this.label,
    this.required = false,
    required this.value,
    required this.options,
    required this.onChange,
  });

  @override
  Widget build(BuildContext context) {
    final hasValue = value.isNotEmpty;
    return GestureDetector(
      onTap: () => showDkBottomSheet(
        context: context,
        child: DkSelectSheet(
          label: label,
          options: options,
          selectedValue: value,
          onSelect: onChange,
        ),
      ),
      child: Container(
        constraints: const BoxConstraints(minHeight: 60),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: AppColors.surface,
          border: Border.all(color: AppColors.line),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (hasValue) ...[
                    Text(
                      required ? '$label *' : label,
                      style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                          color: AppColors.muted),
                    ),
                    const SizedBox(height: 3),
                    Text(value,
                        style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                            color: AppColors.ink)),
                  ] else
                    Text(
                      required ? '$label *' : label,
                      style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: AppColors.subtle),
                    ),
                ],
              ),
            ),
            const Icon(Icons.expand_more_rounded,
                color: AppColors.muted, size: 20),
          ],
        ),
      ),
    );
  }
}
