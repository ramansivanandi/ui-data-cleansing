import 'dart:async';
import 'package:flutter/material.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_theme.dart';
import '../../widgets/dk_button.dart';
import '../../widgets/dk_qid_card.dart';
import '../../widgets/dk_top_nav.dart';

class CaptureScreen extends StatefulWidget {
  final String side;
  final VoidCallback onBack;
  final Future<void> Function() onSubmit;

  const CaptureScreen({
    super.key,
    required this.side,
    required this.onBack,
    required this.onSubmit,
  });

  @override
  State<CaptureScreen> createState() => _CaptureScreenState();
}

class _CaptureScreenState extends State<CaptureScreen> {
  bool _captured = false;
  bool _submitting = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(milliseconds: 1600), () {
      if (mounted) setState(() => _captured = true);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _retake() {
    _timer?.cancel();
    setState(() => _captured = false);
    _timer = Timer(const Duration(milliseconds: 1600), () {
      if (mounted) setState(() => _captured = true);
    });
  }

  Future<void> _handleSubmit() async {
    setState(() => _submitting = true);
    try {
      await widget.onSubmit();
    } catch (_) {
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final title = widget.side == 'front'
        ? AppStrings.captureFront
        : AppStrings.captureBack;

    return Scaffold(
      backgroundColor: AppColors.darkBg,
      body: Column(
        children: [
          DkTopNav(
            title: title,
            onBack: widget.onBack,
            dark: true,
          ),
          Expanded(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: _ViewfinderFrame(
                  captured: _captured,
                  side: widget.side,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 18, 24, 22),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white.withAlpha(40),
                    borderRadius: BorderRadius.circular(99),
                  ),
                  child: Text(title,
                      style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: Colors.white)),
                ),
                const SizedBox(height: 16),
                if (!_captured)
                  Text(AppStrings.captureHint,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontSize: 12,
                          height: 1.5,
                          color: Colors.white.withAlpha(179)))
                else ...[
                  DkButton(
                    label: AppStrings.retake,
                    variant: DkButtonVariant.outline,
                    onPressed: _retake,
                    leadingIcon: const Icon(Icons.camera_alt_outlined, size: 18),
                    backgroundColor: Colors.transparent,
                    foregroundColor: Colors.white,
                  ),
                  const SizedBox(height: 10),
                  DkButton(
                    label: AppStrings.submit,
                    disabled: _submitting,
                    onPressed: _submitting ? null : _handleSubmit,
                    backgroundColor: Colors.white,
                    foregroundColor: AppColors.primary,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ViewfinderFrame extends StatelessWidget {
  final bool captured;
  final String side;
  const _ViewfinderFrame({required this.captured, required this.side});

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1.58,
      child: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              color: captured ? Colors.transparent : const Color(0xFF7A6A55),
            ),
            child: captured
                ? Stack(
                    children: [
                      DkQidCard(side: side),
                      Center(
                        child: Transform.rotate(
                          angle: -0.24,
                          child: Text('SPECIMEN',
                              style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 5,
                                  color: const Color(0xFFDC2E2E).withAlpha(140))),
                        ),
                      ),
                    ],
                  )
                : null,
          ),
          // Corner brackets
          ..._brackets(),
        ],
      ),
    );
  }

  List<Widget> _brackets() => [
        _Bracket(Alignment.topLeft, top: 8, left: 8, bw: '2.5px 0 0 2.5px'),
        _Bracket(Alignment.topRight, top: 8, right: 8, bw: '2.5px 2.5px 0 0'),
        _Bracket(Alignment.bottomLeft, bottom: 8, left: 8, bw: '0 0 2.5px 2.5px'),
        _Bracket(Alignment.bottomRight, bottom: 8, right: 8, bw: '0 2.5px 2.5px 0'),
      ];
}

class _Bracket extends StatelessWidget {
  final Alignment align;
  final double? top, left, right, bottom;
  final String bw;

  const _Bracket(this.align,
      {this.top, this.left, this.right, this.bottom, required this.bw});

  Border _border() {
    final sides = bw.split(' ');
    return Border(
      top: sides[0] != '0'
          ? const BorderSide(color: Colors.white, width: 2.5)
          : BorderSide.none,
      right: sides[1] != '0'
          ? const BorderSide(color: Colors.white, width: 2.5)
          : BorderSide.none,
      bottom: sides[2] != '0'
          ? const BorderSide(color: Colors.white, width: 2.5)
          : BorderSide.none,
      left: sides[3] != '0'
          ? const BorderSide(color: Colors.white, width: 2.5)
          : BorderSide.none,
    );
  }

  BorderRadius _radius() {
    if (align == Alignment.topLeft) return const BorderRadius.only(topLeft: Radius.circular(6));
    if (align == Alignment.topRight) return const BorderRadius.only(topRight: Radius.circular(6));
    if (align == Alignment.bottomLeft) return const BorderRadius.only(bottomLeft: Radius.circular(6));
    return const BorderRadius.only(bottomRight: Radius.circular(6));
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: top,
      left: left,
      right: right,
      bottom: bottom,
      child: Container(
        width: 22,
        height: 22,
        decoration: BoxDecoration(border: _border(), borderRadius: _radius()),
      ),
    );
  }
}
