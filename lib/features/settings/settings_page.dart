// lib/features/settings/settings_page.dart
import 'package:flutter/material.dart';
import '../../core/theme.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _emailAlerts = true;
  bool _smsAlerts = false;
  bool _autoApprove = false;
  bool _maintenanceMode = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Settings', style: AppTextStyles.headlineM),
          const SizedBox(height: 4),
          Text('System configuration and preferences',
              style: AppTextStyles.bodyM),
          const SizedBox(height: AppSpacing.lg),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  // Notifications section
                  _SettingsSection(
                    title: 'Notifications',
                    children: [
                      _SettingsToggle(
                        title: 'Email Alerts',
                        subtitle: 'Receive system alerts via email',
                        value: _emailAlerts,
                        onChanged: (v) => setState(() => _emailAlerts = v),
                      ),
                      _SettingsToggle(
                        title: 'SMS Alerts',
                        subtitle: 'Receive critical alerts via SMS',
                        value: _smsAlerts,
                        onChanged: (v) => setState(() => _smsAlerts = v),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  // Operations section
                  _SettingsSection(
                    title: 'Operations',
                    children: [
                      _SettingsToggle(
                        title: 'Auto-Approve Driver Registrations',
                        subtitle:
                            'Skip manual review for new driver signups',
                        value: _autoApprove,
                        onChanged: (v) => setState(() => _autoApprove = v),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  // System section
                  _SettingsSection(
                    title: 'System',
                    children: [
                      _SettingsToggle(
                        title: 'Maintenance Mode',
                        subtitle: 'Temporarily disable the app for users',
                        value: _maintenanceMode,
                        onChanged: (v) => setState(() => _maintenanceMode = v),
                        dangerous: true,
                      ),
                      _SettingsTile(
                        title: 'API Base URL',
                        subtitle: 'https://api.malert.com',
                        trailing: TextButton(
                          onPressed: () {},
                          child: const Text('Edit'),
                        ),
                      ),
                      _SettingsTile(
                        title: 'App Version',
                        subtitle: '1.0.0 (build 42)',
                        trailing: null,
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  // Save button
                  Align(
                    alignment: Alignment.centerRight,
                    child: ElevatedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.save_outlined, size: 16),
                      label: const Text('Save Settings'),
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

class _SettingsSection extends StatelessWidget {
  final String title;
  final List<Widget> children;
  const _SettingsSection({required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg, AppSpacing.md, AppSpacing.lg, AppSpacing.sm),
            child: Text(title, style: AppTextStyles.headlineS),
          ),
          const Divider(height: 1),
          ...children,
        ],
      ),
    );
  }
}

class _SettingsToggle extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;
  final bool dangerous;
  const _SettingsToggle({
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
    this.dangerous = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg, vertical: AppSpacing.sm),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: AppTextStyles.tableCell.copyWith(
                      color: dangerous ? AppColors.danger : AppColors.slate800,
                      fontWeight: FontWeight.w500,
                    )),
                Text(subtitle, style: AppTextStyles.bodyS),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: dangerous ? AppColors.danger : AppColors.primary,
          ),
        ],
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final Widget? trailing;
  const _SettingsTile({
    required this.title,
    required this.subtitle,
    required this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg, vertical: AppSpacing.sm + 2),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: AppTextStyles.tableCell.copyWith(
                        fontWeight: FontWeight.w500)),
                Text(subtitle, style: AppTextStyles.bodyS),
              ],
            ),
          ),
          if (trailing != null) trailing!,
        ],
      ),
    );
  }
}
