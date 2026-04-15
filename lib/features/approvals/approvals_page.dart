// lib/features/approvals/approvals_page.dart
import 'package:flutter/material.dart';
import '../../core/theme.dart';

class ApprovalsPage extends StatelessWidget {
  const ApprovalsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Approvals', style: AppTextStyles.headlineM),
          const SizedBox(height: 4),
          Text('Review and approve pending requests',
              style: AppTextStyles.bodyM),
          const SizedBox(height: AppSpacing.lg),
          // Stats
          Row(
            children: [
              _ApprovalStat('Pending', '12', AppColors.warning),
              const SizedBox(width: AppSpacing.md),
              _ApprovalStat('Approved Today', '28', AppColors.success),
              const SizedBox(width: AppSpacing.md),
              _ApprovalStat('Rejected Today', '4', AppColors.danger),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          Expanded(
            child: Card(
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.md, vertical: AppSpacing.sm),
                    decoration: const BoxDecoration(
                      border: Border(
                          bottom: BorderSide(color: AppColors.borderColor)),
                    ),
                    child: const Row(
                      children: [
                        _TH('REQUEST', flex: 3),
                        _TH('TYPE', flex: 2),
                        _TH('SUBMITTED BY', flex: 2),
                        _TH('DATE', flex: 2),
                        _TH('ACTIONS', flex: 2),
                      ],
                    ),
                  ),
                  Expanded(
                    child: ListView.builder(
                      itemCount: 8,
                      itemBuilder: (_, i) => _ApprovalRow(i),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ApprovalStat extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  const _ApprovalStat(this.label, this.value, this.color);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(value,
                  style: AppTextStyles.headlineM.copyWith(color: color)),
              Text(label, style: AppTextStyles.bodyM),
            ],
          ),
        ),
      ),
    );
  }
}

class _TH extends StatelessWidget {
  final String label;
  final int flex;
  const _TH(this.label, {this.flex = 1});

  @override
  Widget build(BuildContext context) => Expanded(
      flex: flex, child: Text(label, style: AppTextStyles.tableHeader));
}

class _ApprovalRow extends StatelessWidget {
  final int index;
  const _ApprovalRow(this.index);

  @override
  Widget build(BuildContext context) {
    final requests = [
      'Driver License Verification', 'New Facility Onboarding',
      'Driver Account Activation', 'Region Boundary Update',
      'User Role Change', 'Fleet Vehicle Addition',
      'Driver License Renewal', 'Emergency Contact Update',
    ];
    final types = ['Driver', 'Facility', 'Driver', 'Geography',
      'User', 'Fleet', 'Driver', 'Driver'];
    final submitters = ['Ama Owusu', 'Kofi Asante', 'Abena Boateng',
      'Yaw Darko', 'Akosua Frimpong', 'Kojo Adjei', 'Efua Nyarko',
      'Kwame Mensah'];

    return Container(
      padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md, vertical: AppSpacing.sm + 2),
      decoration: const BoxDecoration(
        border: Border(
            bottom: BorderSide(color: AppColors.borderColor, width: 0.5)),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Text(requests[index % requests.length],
                style: AppTextStyles.tableCell),
          ),
          Expanded(
            flex: 2,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: AppColors.info.withValues(alpha: 0.1),
                borderRadius: AppRadius.full,
              ),
              child: Text(types[index % types.length],
                  style: AppTextStyles.bodyS.copyWith(
                      color: AppColors.info, fontWeight: FontWeight.w600)),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(submitters[index % submitters.length],
                style: AppTextStyles.tableCell),
          ),
          Expanded(
            flex: 2,
            child: Text('Apr ${index + 1}, 2025',
                style: AppTextStyles.tableCell),
          ),
          Expanded(
            flex: 2,
            child: Row(
              children: [
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.success,
                    minimumSize: const Size(60, 28),
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    textStyle: const TextStyle(fontSize: 12),
                  ),
                  child: const Text('Approve'),
                ),
                const SizedBox(width: 6),
                OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.danger,
                    side: const BorderSide(color: AppColors.danger),
                    minimumSize: const Size(56, 28),
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    textStyle: const TextStyle(fontSize: 12),
                  ),
                  child: const Text('Reject'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
