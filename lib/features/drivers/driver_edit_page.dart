// lib/features/drivers/driver_edit_page.dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme.dart';

class DriverEditPage extends StatefulWidget {
  final String driverId;
  const DriverEditPage({super.key, required this.driverId});

  @override
  State<DriverEditPage> createState() => _DriverEditPageState();
}

class _DriverEditPageState extends State<DriverEditPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController(text: 'Kwame Mensah');
  final _phoneCtrl = TextEditingController(text: '+233 24 500 1031');
  final _emailCtrl = TextEditingController(text: 'kwame@example.com');
  final _licenseCtrl = TextEditingController(text: 'GH-DRV-00142');
  bool _isSaving = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _phoneCtrl.dispose();
    _emailCtrl.dispose();
    _licenseCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isSaving = true);
    await Future.delayed(const Duration(milliseconds: 800));
    setState(() => _isSaving = false);
    if (mounted) context.go('/drivers');
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              IconButton(
                onPressed: () => context.go('/drivers'),
                icon: const Icon(Icons.arrow_back_rounded),
                style: IconButton.styleFrom(
                    foregroundColor: AppColors.slate600),
              ),
              const SizedBox(width: 8),
              Text('Edit Driver #${widget.driverId}',
                  style: AppTextStyles.headlineM),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          Expanded(
            child: SingleChildScrollView(
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Personal Information',
                            style: AppTextStyles.headlineS),
                        const SizedBox(height: AppSpacing.md),
                        Row(
                          children: [
                            Expanded(
                              child: TextFormField(
                                controller: _nameCtrl,
                                decoration: const InputDecoration(
                                    labelText: 'Full Name'),
                                validator: (v) =>
                                    (v == null || v.isEmpty) ? 'Required' : null,
                              ),
                            ),
                            const SizedBox(width: AppSpacing.md),
                            Expanded(
                              child: TextFormField(
                                controller: _phoneCtrl,
                                decoration: const InputDecoration(
                                    labelText: 'Phone Number'),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.md),
                        TextFormField(
                          controller: _emailCtrl,
                          decoration: const InputDecoration(
                              labelText: 'Email Address'),
                        ),
                        const SizedBox(height: AppSpacing.xl),
                        Text('License Information',
                            style: AppTextStyles.headlineS),
                        const SizedBox(height: AppSpacing.md),
                        TextFormField(
                          controller: _licenseCtrl,
                          decoration: const InputDecoration(
                              labelText: 'License Number'),
                        ),
                        const SizedBox(height: AppSpacing.xl),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            OutlinedButton(
                              onPressed: () => context.go('/drivers'),
                              child: const Text('Cancel'),
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            ElevatedButton(
                              onPressed: _isSaving ? null : _save,
                              child: _isSaving
                                  ? const SizedBox(
                                      width: 16,
                                      height: 16,
                                      child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                          color: Colors.white))
                                  : const Text('Update Driver'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
