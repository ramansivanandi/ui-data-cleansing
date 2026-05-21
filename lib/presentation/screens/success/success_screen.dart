import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_theme.dart';
import '../../widgets/dk_button.dart';
import '../../widgets/dk_top_nav.dart';

class SuccessScreen extends StatelessWidget {
  final VoidCallback onClose;

  const SuccessScreen({super.key, required this.onClose});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColors.success, Color(0xFF167A4B)],
          ),
        ),
        child: Column(
          children: [
            DkTopNav(title: '', dark: true),
            Expanded(
              flex: 1,
              child: Align(
                alignment: Alignment.bottomCenter,
                child: Container(
                  width: 88,
                  height: 88,
                  margin: const EdgeInsets.only(bottom: 28),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withAlpha(46),
                    border: Border.all(color: Colors.white.withAlpha(102), width: 1.5),
                  ),
                  child: Center(
                    child: Container(
                      width: 60,
                      height: 60,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white,
                      ),
                      child: const Icon(Icons.check_rounded,
                          color: AppColors.success, size: 32),
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      AppStrings.successTitle,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                        height: 1.25,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      AppStrings.successDate,
                      style: TextStyle(
                        fontSize: 12.5,
                        color: Colors.white.withAlpha(199),
                      ),
                    ),
                    const SizedBox(height: 28),
                    Text(
                      AppStrings.referenceNo,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.white.withAlpha(199),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          AppStrings.referenceVal,
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                            letterSpacing: 1,
                          ),
                        ),
                        const SizedBox(width: 10),
                        GestureDetector(
                          onTap: () => Clipboard.setData(
                              const ClipboardData(text: AppStrings.referenceVal)),
                          child: Container(
                            width: 30,
                            height: 30,
                            decoration: BoxDecoration(
                              color: Colors.white.withAlpha(46),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Icon(Icons.copy_outlined,
                                color: Colors.white, size: 15),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 18, 22, 22),
              child: DkButton(
                label: AppStrings.close,
                backgroundColor: Colors.white,
                foregroundColor: AppColors.success,
                onPressed: onClose,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
