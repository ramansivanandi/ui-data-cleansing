import 'dart:async';
import 'package:flutter/material.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_theme.dart';
import '../../widgets/dk_button.dart';
import '../../widgets/dk_top_nav.dart';
import '../../widgets/otp_keypad.dart';

class OtpScreen extends StatefulWidget {
  final VoidCallback onBack;
  final VoidCallback onClose;
  /// Called with the 6-digit code; should navigate away on success and return true,
  /// or return false to show an error (wrong OTP).
  final Future<bool> Function(String otp) onVerify;
  /// Optional: called once on screen init to trigger OTP delivery.
  final Future<void> Function()? onSend;

  const OtpScreen({
    super.key,
    required this.onBack,
    required this.onClose,
    required this.onVerify,
    this.onSend,
  });

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final List<String> _code = List.filled(6, '');
  int _secs = 59;
  Timer? _timer;
  bool _loading = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_secs > 0 && mounted) setState(() => _secs--);
    });
    widget.onSend?.call();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _press(String digit) {
    final i = _code.indexWhere((c) => c.isEmpty);
    if (i == -1) return;
    setState(() { _code[i] = digit; _error = null; });
  }

  void _back() {
    int i = _code.lastIndexWhere((c) => c.isNotEmpty);
    if (i >= 0) setState(() => _code[i] = '');
  }

  bool get _filled => _code.every((c) => c.isNotEmpty);
  int get _cursor => _code.indexWhere((c) => c.isEmpty);

  Future<void> _resend() async {
    _timer?.cancel();
    setState(() {
      _secs = 59;
      _code.fillRange(0, 6, '');
      _error = null;
    });
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_secs > 0 && mounted) setState(() => _secs--);
    });
    await widget.onSend?.call();
  }

  Future<void> _handleVerify() async {
    setState(() { _loading = true; _error = null; });
    try {
      final ok = await widget.onVerify(_code.join());
      if (!ok && mounted) setState(() => _error = AppStrings.invalidOtp);
    } catch (_) {
      if (mounted) setState(() => _error = AppStrings.verifyFailed);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          DkTopNav(
            title: AppStrings.enterOtp,
            onBack: widget.onBack,
            onClose: widget.onClose,
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(22, 12, 22, 8),
              child: Column(
                children: [
                  Text(
                    AppStrings.otpHint,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      height: 1.5,
                      color: AppColors.muted,
                    ),
                  ),
                  const SizedBox(height: 28),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(6, (i) {
                      final filled = _code[i].isNotEmpty;
                      final isCursor = i == _cursor && !_filled;
                      return Container(
                        width: 34,
                        height: 42,
                        margin: const EdgeInsets.symmetric(horizontal: 7),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          border: Border(
                            bottom: BorderSide(
                              color: isCursor ? AppColors.primary : AppColors.line,
                              width: 2,
                            ),
                          ),
                        ),
                        child: filled
                            ? Container(
                                width: 10,
                                height: 10,
                                decoration: const BoxDecoration(
                                  color: AppColors.ink,
                                  shape: BoxShape.circle,
                                ),
                              )
                            : Text('•',
                                style: TextStyle(
                                    fontSize: 22,
                                    color: AppColors.subtle,
                                    height: 1)),
                      );
                    }),
                  ),
                  const SizedBox(height: 12),
                  if (_error != null)
                    Text(
                      _error!,
                      style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFFDC2E2E),
                          fontWeight: FontWeight.w500),
                    ),
                  const SizedBox(height: 10),
                  if (_secs > 0)
                    RichText(
                      text: TextSpan(
                        style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: AppColors.muted),
                        children: [
                          const TextSpan(text: '${AppStrings.resendCode} '),
                          TextSpan(
                            text: '00:${_secs.toString().padLeft(2, '0')}',
                            style: const TextStyle(
                                color: AppColors.primary,
                                fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                    )
                  else
                    GestureDetector(
                      onTap: _resend,
                      child: const Text(
                        AppStrings.resendNow,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primary,
                          decoration: TextDecoration.underline,
                          decorationColor: AppColors.primary,
                        ),
                      ),
                    ),
                  const SizedBox(height: 18),
                  DkButton(
                    label: _loading ? AppStrings.verifying : AppStrings.verify,
                    disabled: !_filled || _loading,
                    onPressed: _filled && !_loading ? _handleVerify : null,
                  ),
                  const Spacer(),
                ],
              ),
            ),
          ),
          OtpKeypad(onPress: _press, onBackspace: _back),
        ],
      ),
    );
  }
}
