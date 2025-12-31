import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../utils/app_colors.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _darkMode = false;
  bool _biometricAuth = true;
  bool _autoUpdate = true;
  String _language = 'English';
  String _currency = 'INR (₹)';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          'Settings',
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Account Settings
            _buildSection('Account', [
              _buildTile(
                'Edit Profile',
                'Update your personal information',
                Icons.person_outline,
                onTap: () {},
              ),
              _buildTile(
                'Change Password',
                'Update your password',
                Icons.lock_outline,
                onTap: () {},
              ),
              _buildTile(
                'Privacy Settings',
                'Manage your privacy preferences',
                Icons.privacy_tip_outlined,
                onTap: () {},
              ),
            ]).animate().fadeIn().slideY(begin: 0.2, end: 0),

            const SizedBox(height: 16),

            // App Preferences
            _buildSection('Preferences', [
              _buildSwitchTile(
                'Dark Mode',
                'Use dark theme',
                Icons.dark_mode_outlined,
                _darkMode,
                (value) => setState(() => _darkMode = value),
              ),
              _buildSwitchTile(
                'Biometric Authentication',
                'Use fingerprint/face ID to login',
                Icons.fingerprint,
                _biometricAuth,
                (value) => setState(() => _biometricAuth = value),
              ),
              _buildSwitchTile(
                'Auto Update',
                'Automatically update the app',
                Icons.system_update,
                _autoUpdate,
                (value) => setState(() => _autoUpdate = value),
              ),
              _buildSelectionTile(
                'Language',
                _language,
                Icons.language,
                onTap: () => _showLanguageDialog(),
              ),
              _buildSelectionTile(
                'Currency',
                _currency,
                Icons.currency_rupee,
                onTap: () => _showCurrencyDialog(),
              ),
            ]).animate(delay: 100.ms).fadeIn().slideY(begin: 0.2, end: 0),

            const SizedBox(height: 16),

            // Data & Storage
            _buildSection('Data & Storage', [
              _buildTile(
                'Clear Cache',
                'Free up storage space',
                Icons.cleaning_services_outlined,
                onTap: () {},
              ),
              _buildTile(
                'Download Settings',
                'Manage video download quality',
                Icons.download_outlined,
                onTap: () {},
              ),
              _buildTile(
                'Data Usage',
                'View app data consumption',
                Icons.data_usage_outlined,
                onTap: () {},
              ),
            ]).animate(delay: 200.ms).fadeIn().slideY(begin: 0.2, end: 0),

            const SizedBox(height: 16),

            // About
            _buildSection('About', [
              _buildTile(
                'App Version',
                '1.0.0 (Build 1)',
                Icons.info_outline,
                showArrow: false,
              ),
              _buildTile(
                'Terms of Service',
                'Read our terms',
                Icons.description_outlined,
                onTap: () {},
              ),
              _buildTile(
                'Privacy Policy',
                'View privacy policy',
                Icons.policy_outlined,
                onTap: () {},
              ),
            ]).animate(delay: 300.ms).fadeIn().slideY(begin: 0.2, end: 0),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(String title, List<Widget> children) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 4, bottom: 12),
            child: Text(
              title,
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [AppColors.cardShadow],
            ),
            child: Column(children: children),
          ),
        ],
      ),
    );
  }

  Widget _buildTile(
    String title,
    String subtitle,
    IconData icon, {
    VoidCallback? onTap,
    bool showArrow = true,
  }) {
    return ListTile(
      onTap: onTap,
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: AppColors.primary.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: AppColors.primary, size: 22),
      ),
      title: Text(
        title,
        style: GoogleFonts.poppins(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: GoogleFonts.poppins(
          fontSize: 12,
          color: AppColors.textSecondary,
        ),
      ),
      trailing: showArrow
          ? const Icon(Icons.chevron_right, color: AppColors.textSecondary)
          : null,
    );
  }

  Widget _buildSwitchTile(
    String title,
    String subtitle,
    IconData icon,
    bool value,
    ValueChanged<bool> onChanged,
  ) {
    return ListTile(
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: AppColors.primary.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: AppColors.primary, size: 22),
      ),
      title: Text(
        title,
        style: GoogleFonts.poppins(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: GoogleFonts.poppins(
          fontSize: 12,
          color: AppColors.textSecondary,
        ),
      ),
      trailing: Switch(
        value: value,
        onChanged: onChanged,
        activeColor: AppColors.primary,
      ),
    );
  }

  Widget _buildSelectionTile(
    String title,
    String value,
    IconData icon, {
    VoidCallback? onTap,
  }) {
    return ListTile(
      onTap: onTap,
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: AppColors.primary.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: AppColors.primary, size: 22),
      ),
      title: Text(
        title,
        style: GoogleFonts.poppins(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            value,
            style: GoogleFonts.poppins(
              fontSize: 13,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(width: 4),
          const Icon(Icons.chevron_right, color: AppColors.textSecondary),
        ],
      ),
    );
  }

  void _showLanguageDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Select Language',
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildLanguageOption('English'),
            _buildLanguageOption('हिंदी'),
            _buildLanguageOption('தமிழ்'),
            _buildLanguageOption('తెలుగు'),
            _buildLanguageOption('ಕನ್ನಡ'),
          ],
        ),
      ),
    );
  }

  void _showCurrencyDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Select Currency',
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildCurrencyOption('INR (₹)'),
            _buildCurrencyOption('USD (\$)'),
            _buildCurrencyOption('EUR (€)'),
          ],
        ),
      ),
    );
  }

  Widget _buildLanguageOption(String language) {
    return RadioListTile<String>(
      title: Text(language, style: GoogleFonts.poppins()),
      value: language,
      groupValue: _language,
      onChanged: (value) {
        setState(() => _language = value!);
        Navigator.pop(context);
      },
      activeColor: AppColors.primary,
    );
  }

  Widget _buildCurrencyOption(String currency) {
    return RadioListTile<String>(
      title: Text(currency, style: GoogleFonts.poppins()),
      value: currency,
      groupValue: _currency,
      onChanged: (value) {
        setState(() => _currency = value!);
        Navigator.pop(context);
      },
      activeColor: AppColors.primary,
    );
  }
}
