import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../utils/app_colors.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  bool _pushNotifications = true;
  bool _emailNotifications = true;
  bool _smsNotifications = false;
  bool _appointmentReminders = true;
  bool _healthTips = true;
  bool _promotions = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          'Notifications',
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Notification Channels
            _buildSection('Notification Channels', [
              _buildSwitchTile(
                'Push Notifications',
                'Receive notifications on your device',
                _pushNotifications,
                (value) => setState(() => _pushNotifications = value),
                Icons.notifications_active_outlined,
              ),
              _buildSwitchTile(
                'Email Notifications',
                'Receive updates via email',
                _emailNotifications,
                (value) => setState(() => _emailNotifications = value),
                Icons.email_outlined,
              ),
              _buildSwitchTile(
                'SMS Notifications',
                'Receive SMS alerts',
                _smsNotifications,
                (value) => setState(() => _smsNotifications = value),
                Icons.sms_outlined,
              ),
            ]).animate().fadeIn().slideY(begin: 0.2, end: 0),

            const SizedBox(height: 16),

            // Notification Types
            _buildSection('Notification Types', [
              _buildSwitchTile(
                'Appointment Reminders',
                'Get reminders for upcoming appointments',
                _appointmentReminders,
                (value) => setState(() => _appointmentReminders = value),
                Icons.calendar_today_outlined,
              ),
              _buildSwitchTile(
                'Health Tips',
                'Daily health and wellness tips',
                _healthTips,
                (value) => setState(() => _healthTips = value),
                Icons.favorite_outline,
              ),
              _buildSwitchTile(
                'Promotions & Offers',
                'Special deals and discounts',
                _promotions,
                (value) => setState(() => _promotions = value),
                Icons.local_offer_outlined,
              ),
            ]).animate(delay: 100.ms).fadeIn().slideY(begin: 0.2, end: 0),

            const SizedBox(height: 24),

            // Recent Notifications
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Recent Notifications',
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildNotificationItem(
                    Icons.event_available,
                    'Appointment Confirmed',
                    'Your appointment with Dr. Kumar is confirmed for tomorrow at 10:00 AM',
                    '2 hours ago',
                    AppColors.primary,
                  ),
                  _buildNotificationItem(
                    Icons.local_offer,
                    'Special Offer',
                    'Get 20% off on your next health checkup. Valid till Dec 31.',
                    '5 hours ago',
                    AppColors.accent,
                  ),
                  _buildNotificationItem(
                    Icons.favorite,
                    'Health Tip',
                    'Drink at least 8 glasses of water daily to stay hydrated.',
                    '1 day ago',
                    AppColors.secondary,
                  ),
                ],
              ),
            ).animate(delay: 200.ms).fadeIn().slideY(begin: 0.2, end: 0),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(String title, List<Widget> children) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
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

  Widget _buildSwitchTile(
    String title,
    String subtitle,
    bool value,
    ValueChanged<bool> onChanged,
    IconData icon,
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

  Widget _buildNotificationItem(
    IconData icon,
    String title,
    String message,
    String time,
    Color color,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [AppColors.cardShadow],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  message,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                    height: 1.4,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  time,
                  style: GoogleFonts.poppins(
                    fontSize: 11,
                    color: AppColors.textSecondary.withOpacity(0.7),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
