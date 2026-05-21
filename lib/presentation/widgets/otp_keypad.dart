import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

class OtpKeypad extends StatelessWidget {
  final ValueChanged<String> onPress;
  final VoidCallback onBackspace;

  const OtpKeypad({
    super.key,
    required this.onPress,
    required this.onBackspace,
  });

  static const _keys = [
    ('1', ''), ('2', 'ABC'), ('3', 'DEF'),
    ('4', 'GHI'), ('5', 'JKL'), ('6', 'MNO'),
    ('7', 'PQRS'), ('8', 'TUV'), ('9', 'WXYZ'),
    ('', ''), ('0', ''), ('⌫', ''),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.keypadBg,
      padding: const EdgeInsets.fromLTRB(4, 8, 4, 12),
      child: GridView.count(
        crossAxisCount: 3,
        shrinkWrap: true,
        mainAxisSpacing: 6,
        crossAxisSpacing: 6,
        childAspectRatio: 1.7,
        physics: const NeverScrollableScrollPhysics(),
        children: _keys.map((k) {
          if (k.$1.isEmpty) return const SizedBox.shrink();
          if (k.$1 == '⌫') {
            return _KeyCell(
              onTap: onBackspace,
              child: const Icon(Icons.backspace_outlined, size: 22, color: Colors.black),
              isBlank: true,
            );
          }
          return _KeyCell(
            onTap: () => onPress(k.$1),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(k.$1,
                    style: const TextStyle(
                        fontSize: 27,
                        fontWeight: FontWeight.w400,
                        color: Colors.black,
                        height: 1)),
                if (k.$2.isNotEmpty)
                  Text(k.$2,
                      style: const TextStyle(
                          fontSize: 9.5,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 2,
                          color: Colors.black,
                          height: 1.2)),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _KeyCell extends StatelessWidget {
  final Widget child;
  final VoidCallback onTap;
  final bool isBlank;

  const _KeyCell({
    required this.child,
    required this.onTap,
    this.isBlank = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 46,
        decoration: isBlank
            ? null
            : BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x2E000000),
                    blurRadius: 0,
                    offset: Offset(0, 1),
                  ),
                ],
              ),
        alignment: Alignment.center,
        child: child,
      ),
    );
  }
}
