import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_theme.dart';
import '../../providers/account_provider.dart';
import '../../widgets/dk_button.dart';
import '../../widgets/dk_top_nav.dart';

class AccountConfirmScreen extends ConsumerStatefulWidget {
  final VoidCallback onBack;
  final VoidCallback onClose;
  final Future<void> Function() onConfirm;

  const AccountConfirmScreen({
    super.key,
    required this.onBack,
    required this.onClose,
    required this.onConfirm,
  });

  @override
  ConsumerState<AccountConfirmScreen> createState() =>
      _AccountConfirmScreenState();
}

class _AccountConfirmScreenState extends ConsumerState<AccountConfirmScreen> {
  bool _loading = false;

  String _fmt(String d) {
    final parts = d.split('-');
    if (parts.length == 3) return '${parts[0]}/${parts[1]}/${parts[2]}';
    return d;
  }

  Future<void> _handleConfirm() async {
    setState(() => _loading = true);
    try {
      await widget.onConfirm();
    } catch (_) {
      // silently ignore; the API layer logs errors
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final v = ref.watch(accountNotifierProvider);
    final sections = [
      _Section('Personal details', [
        ['Purpose of account', v.purpose],
        ['Passport No', v.passportNo],
        ['Passport issue date', _fmt(v.passportIssue)],
        ['Passport expiry date', _fmt(v.passportExpiry)],
        ['QID No', v.qidNo],
        ['QID Expiry Date', _fmt(v.qidExpiry)],
        ['Social Status', v.socialStatus],
      ]),
      _Section('FATCA forms', [
        ['Are you a US citizen/resident or Green Card holder?', v.greenCard],
        if (v.greenCard == 'Yes') ['US Tax ID No', v.usTaxId],
        ['Do you have a dual nationality?', v.dualNationality],
        if (v.dualNationality == 'Yes') ['Country of dual nationality', v.dualCountry],
      ]),
      _Section('Qatar local address', [
        ['Home address in Qatar', v.homeAddress],
        ['Building No / Flat /Villa No', v.buildingNo],
        ['Zone No', v.zoneNo],
        ['City', v.city],
        ['Mobile No', v.mobile],
        ['Email address', v.email],
      ]),
      _Section('Home country address', [
        ['Country', v.hcCountry],
        ['Building name / House No', v.hcBuilding],
        ['Street No', v.hcStreet],
        ['Town/Residential area', v.hcTown],
        ['City', v.hcCity],
      ]),
      _Section('Next of kin', [
        ['Full name', v.kinName],
        ['Mobile No', v.kinMobile],
      ]),
      _Section('Financial profile', [
        ['Source of funds', v.sourceOfFunds],
        ['Monthly income', v.monthlyIncome],
        ['Annual income', v.annualIncome],
        ['Annual expense', v.annualExpense],
      ]),
      _Section('Employment details', [
        ['Sector', v.sector],
        ['Company name', v.companyName],
        ['Business phone No', v.empMobile],
        ['Joining date', _fmt(v.joiningDate)],
        ['P.O Box', v.empPoBox],
      ]),
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          DkTopNav(
            title: AppStrings.confirmYourInfo,
            onBack: widget.onBack,
            onClose: widget.onClose,
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(18, 2, 18, 8),
              children: sections.map((s) => _SectionWidget(section: s)).toList(),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 10, 18, 14),
            child: DkButton(
              label: _loading ? AppStrings.submitting : AppStrings.confirm,
              disabled: _loading,
              onPressed: _loading ? null : _handleConfirm,
            ),
          ),
        ],
      ),
    );
  }
}

class _Section {
  final String title;
  final List<List<String>> rows;
  _Section(this.title, this.rows);
}

class _SectionWidget extends StatelessWidget {
  final _Section section;
  const _SectionWidget({required this.section});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(4, 4, 4, 10),
          child: Text(section.title,
              style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: AppColors.ink)),
        ),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                  color: const Color(0xFF0D2048).withAlpha(10), blurRadius: 2)
            ],
          ),
          child: Column(
            children: [
              for (int i = 0; i < section.rows.length; i++) ...[
                if (i > 0)
                  Divider(height: 1, thickness: 1, color: AppColors.line),
                Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(section.rows[i][0],
                          style: const TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w500,
                              color: AppColors.muted)),
                      const SizedBox(height: 3),
                      Text(
                        section.rows[i][1].isEmpty ? '—' : section.rows[i][1],
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: section.rows[i][1].isEmpty
                              ? AppColors.subtle
                              : AppColors.ink,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 18),
      ],
    );
  }
}
