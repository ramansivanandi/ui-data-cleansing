import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/config/app_config.dart';
import '../core/constants/app_strings.dart';
import '../presentation/providers/account_provider.dart';
import '../presentation/providers/fatca_provider.dart';
import '../presentation/providers/profile_provider.dart';
import '../presentation/providers/qid_provider.dart';
import '../presentation/providers/tax_provider.dart';
import '../presentation/screens/account/account_confirm_screen.dart';
import '../presentation/screens/account/account_step_screen.dart';
import '../presentation/screens/fatca/fatca_confirm_screen.dart';
import '../presentation/screens/fatca/w8_identity_screen.dart';
import '../presentation/screens/fatca/w8_treaty_screen.dart';
import '../presentation/screens/fatca/w9_confirm_screen.dart';
import '../presentation/screens/fatca/w9_identity_screen.dart';
import '../presentation/screens/fatca/w9_tin_screen.dart';
import '../presentation/screens/otp/otp_screen.dart';
import '../presentation/screens/profile/profile_screen.dart';
import '../presentation/screens/qid/capture_screen.dart';
import '../presentation/screens/qid/confirm_id_screen.dart';
import '../presentation/screens/qid/id_upload_screen.dart';
import '../presentation/screens/success/generic_success_screen.dart';
import '../presentation/screens/success/success_screen.dart';
import '../presentation/screens/tax/tax_confirm_screen.dart';
import '../presentation/screens/tax/tax_personal_screen.dart';
import '../presentation/screens/tax/tax_residence_screen.dart';

const _accStepKeys = [
  'purpose', 'identity', 'fatca', 'qatarAddress', 'hcAddress',
  'nextOfKin', 'financial', 'employment', 'relations',
];

GoRouter buildRouter(Ref ref) {
  final profileNotifier = ref.read(profileNotifierProvider.notifier);
  final qidNotifier     = ref.read(qidNotifierProvider.notifier);
  final remote          = ref.read(remoteDataSourceProvider);

  String getMobile() {
    final m = ref.read(accountNotifierProvider).mobile;
    return m.isNotEmpty ? m : AppConfig.defaultMobile;
  }

  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (ctx, _) => ProfileScreen(
          onItemTap: (key) {
            switch (key) {
              case 'qid':     ctx.go('/qid/upload/front');
              case 'account': ctx.go('/account/purpose');
              case 'tax':     ctx.go('/tax/personal');
              case 'fatca8':  ctx.go('/w8/identity');
              case 'fatca9':  ctx.go('/w9/identity');
            }
          },
        ),
      ),

      // ── QID flow ─────────────────────────────────────────────────────────

      GoRoute(
        path: '/qid/upload/:side',
        builder: (ctx, state) {
          final side = state.pathParameters['side']!;
          return IdUploadScreen(
            side: side,
            onBack: side == 'front'
                ? () => ctx.go('/')
                : () => ctx.go('/qid/confirm-front'),
            onClose: () => ctx.go('/'),
            onPickGallery: side == 'front'
                ? () => ctx.go('/qid/confirm-front')
                : () => ctx.go('/qid/confirm-both'),
            onTakePhoto: () => ctx.go('/qid/capture/$side'),
          );
        },
      ),
      GoRoute(
        path: '/qid/capture/:side',
        builder: (ctx, state) {
          final side = state.pathParameters['side']!;
          return CaptureScreen(
            side: side,
            onBack: () => ctx.go('/qid/upload/$side'),
            onSubmit: () async {
              try {
                await remote.captureQid(
                  side,
                  'QID_${side.toUpperCase()}_${DateTime.now().millisecondsSinceEpoch}',
                );
                if (side == 'front') { qidNotifier.captureFront(); }
                else { qidNotifier.captureBack(); }
              } catch (_) {}
              if (ctx.mounted) {
                ctx.go(side == 'front' ? '/qid/confirm-front' : '/qid/confirm-both');
              }
            },
          );
        },
      ),
      GoRoute(
        path: '/qid/confirm-front',
        builder: (ctx, _) => ConfirmIdScreen(
          onBack: () => ctx.go('/qid/upload/front'),
          onClose: () => ctx.go('/'),
          onSubmit: () => ctx.go('/qid/upload/back'),
          onReplace: () => ctx.go('/qid/upload/front'),
        ),
      ),
      GoRoute(
        path: '/qid/confirm-both',
        builder: (ctx, _) => ConfirmIdScreen(
          showBoth: true,
          onBack: () => ctx.go('/qid/upload/back'),
          onClose: () => ctx.go('/'),
          onSubmit: () => ctx.go('/qid/otp'),
          onReplace: () => ctx.go('/qid/capture/back'),
        ),
      ),
      GoRoute(
        path: '/qid/otp',
        builder: (ctx, _) => OtpScreen(
          onBack: () => ctx.go('/qid/confirm-both'),
          onClose: () => ctx.go('/'),
          onSend: () => remote.sendOtp(getMobile()),
          onVerify: (otp) async {
            final ok = await remote.verifyOtp(otp, 'qid');
            if (ok && ctx.mounted) ctx.go('/qid/success');
            return ok;
          },
        ),
      ),
      GoRoute(
        path: '/qid/success',
        builder: (ctx, _) => SuccessScreen(onClose: () {
          profileNotifier.markDone('qid');
          ctx.go('/');
        }),
      ),

      // ── Account flow ──────────────────────────────────────────────────────

      for (int i = 0; i < _accStepKeys.length; i++)
        GoRoute(
          path: '/account/${_accStepKeys[i]}',
          builder: (ctx, _) => AccountStepScreen(
            stepIndex: i,
            onBack: i == 0
                ? () => ctx.go('/')
                : () => ctx.go('/account/${_accStepKeys[i - 1]}'),
            onClose: () => ctx.go('/'),
            onNext: i == _accStepKeys.length - 1
                ? () => ctx.go('/account/confirm')
                : () => ctx.go('/account/${_accStepKeys[i + 1]}'),
          ),
        ),
      GoRoute(
        path: '/account/confirm',
        builder: (ctx, _) => AccountConfirmScreen(
          onBack: () => ctx.go('/account/relations'),
          onClose: () => ctx.go('/'),
          onConfirm: () async {
            try {
              await remote.submitAccount(ref.read(accountNotifierProvider).toMap());
            } catch (_) {}
            if (ctx.mounted) ctx.go('/account/otp');
          },
        ),
      ),
      GoRoute(
        path: '/account/otp',
        builder: (ctx, _) => OtpScreen(
          onBack: () => ctx.go('/account/confirm'),
          onClose: () => ctx.go('/'),
          onSend: () => remote.sendOtp(getMobile()),
          onVerify: (otp) async {
            final ok = await remote.verifyOtp(otp, 'account');
            if (ok && ctx.mounted) ctx.go('/account/success');
            return ok;
          },
        ),
      ),
      GoRoute(
        path: '/account/success',
        builder: (ctx, _) => GenericSuccessScreen(
          title: AppStrings.accountSuccess,
          onClose: () {
            profileNotifier.markDone('account');
            ctx.go('/');
          },
        ),
      ),

      // ── Tax flow ──────────────────────────────────────────────────────────

      GoRoute(
        path: '/tax/personal',
        builder: (ctx, _) => TaxPersonalScreen(
          onBack: () => ctx.go('/'),
          onClose: () => ctx.go('/'),
          onNext: () => ctx.go('/tax/residence'),
        ),
      ),
      GoRoute(
        path: '/tax/residence',
        builder: (ctx, _) => TaxResidenceScreen(
          onBack: () => ctx.go('/tax/personal'),
          onClose: () => ctx.go('/'),
          onNext: () => ctx.go('/tax/confirm'),
        ),
      ),
      GoRoute(
        path: '/tax/confirm',
        builder: (ctx, _) => TaxConfirmScreen(
          onBack: () => ctx.go('/tax/residence'),
          onClose: () => ctx.go('/'),
          onConfirm: () async {
            try {
              await remote.submitTax(ref.read(taxNotifierProvider).toMap());
            } catch (_) {}
            if (ctx.mounted) ctx.go('/tax/otp');
          },
        ),
      ),
      GoRoute(
        path: '/tax/otp',
        builder: (ctx, _) => OtpScreen(
          onBack: () => ctx.go('/tax/confirm'),
          onClose: () => ctx.go('/'),
          onSend: () => remote.sendOtp(getMobile()),
          onVerify: (otp) async {
            final ok = await remote.verifyOtp(otp, 'tax');
            if (ok && ctx.mounted) ctx.go('/tax/success');
            return ok;
          },
        ),
      ),
      GoRoute(
        path: '/tax/success',
        builder: (ctx, _) => GenericSuccessScreen(
          title: AppStrings.taxSuccess,
          onClose: () {
            profileNotifier.markDone('tax');
            ctx.go('/');
          },
        ),
      ),

      // ── W8 flow ───────────────────────────────────────────────────────────

      GoRoute(
        path: '/w8/identity',
        builder: (ctx, _) => W8IdentityScreen(
          onBack: () => ctx.go('/'),
          onClose: () => ctx.go('/'),
          onNext: () => ctx.go('/w8/treaty'),
        ),
      ),
      GoRoute(
        path: '/w8/treaty',
        builder: (ctx, _) => W8TreatyScreen(
          onBack: () => ctx.go('/w8/identity'),
          onClose: () => ctx.go('/'),
          onNext: () => ctx.go('/w8/confirm'),
        ),
      ),
      GoRoute(
        path: '/w8/confirm',
        builder: (ctx, _) => FatcaConfirmScreen(
          onBack: () => ctx.go('/w8/treaty'),
          onClose: () => ctx.go('/'),
          onConfirm: () async {
            try {
              await remote.submitFatcaW8(ref.read(fatcaW8NotifierProvider).toMap());
            } catch (_) {}
            if (ctx.mounted) ctx.go('/w8/otp');
          },
        ),
      ),
      GoRoute(
        path: '/w8/otp',
        builder: (ctx, _) => OtpScreen(
          onBack: () => ctx.go('/w8/confirm'),
          onClose: () => ctx.go('/'),
          onSend: () => remote.sendOtp(getMobile()),
          onVerify: (otp) async {
            final ok = await remote.verifyOtp(otp, 'fatca8');
            if (ok && ctx.mounted) ctx.go('/w8/success');
            return ok;
          },
        ),
      ),
      GoRoute(
        path: '/w8/success',
        builder: (ctx, _) => GenericSuccessScreen(
          title: AppStrings.w8Success,
          onClose: () {
            profileNotifier.markDone('fatca8');
            ctx.go('/');
          },
        ),
      ),

      // ── W9 flow ───────────────────────────────────────────────────────────

      GoRoute(
        path: '/w9/identity',
        builder: (ctx, _) => W9IdentityScreen(
          onBack: () => ctx.go('/'),
          onClose: () => ctx.go('/'),
          onNext: () => ctx.go('/w9/tin'),
        ),
      ),
      GoRoute(
        path: '/w9/tin',
        builder: (ctx, _) => W9TinScreen(
          onBack: () => ctx.go('/w9/identity'),
          onClose: () => ctx.go('/'),
          onNext: () => ctx.go('/w9/confirm'),
        ),
      ),
      GoRoute(
        path: '/w9/confirm',
        builder: (ctx, _) => W9ConfirmScreen(
          onBack: () => ctx.go('/w9/tin'),
          onClose: () => ctx.go('/'),
          onConfirm: () async {
            try {
              await remote.submitFatcaW9(ref.read(fatcaW9NotifierProvider).toMap());
            } catch (_) {}
            if (ctx.mounted) ctx.go('/w9/otp');
          },
        ),
      ),
      GoRoute(
        path: '/w9/otp',
        builder: (ctx, _) => OtpScreen(
          onBack: () => ctx.go('/w9/confirm'),
          onClose: () => ctx.go('/'),
          onSend: () => remote.sendOtp(getMobile()),
          onVerify: (otp) async {
            final ok = await remote.verifyOtp(otp, 'fatca9');
            if (ok && ctx.mounted) ctx.go('/w9/success');
            return ok;
          },
        ),
      ),
      GoRoute(
        path: '/w9/success',
        builder: (ctx, _) => GenericSuccessScreen(
          title: AppStrings.w9Success,
          ctaLabel: AppStrings.complete,
          onClose: () {
            profileNotifier.markDone('fatca9');
            ctx.go('/');
          },
        ),
      ),
    ],
  );
}

final routerProvider = Provider<GoRouter>((ref) => buildRouter(ref));
