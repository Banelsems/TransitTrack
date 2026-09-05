import 'package:flutter/material.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  int _selectedIndex = 0; // 0: All, 1: Unread

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F1115), // Very dark blue/black
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text('Notifications', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 24)),
        actions: [
          TextButton(
            onPressed: () {},
            child: const Text('Mark all as read', style: TextStyle(color: Color(0xFF4285F4), fontWeight: FontWeight.bold)),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Expanded(child: _buildTabButton(0, 'All')),
                const SizedBox(width: 16),
                Expanded(child: _buildTabButton(1, 'Unread')),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              children: [
                _buildNotificationItem(
                  icon: Icons.local_shipping,
                  iconColor: const Color(0xFF60A5FA), // Blue
                  iconBg: const Color(0xFF1E3A8A),
                  title: 'Package Arrived at Warehouse',
                  description: 'Shipment #TRK-9902 has been checked in at Rotterdam Terminal 4.',
                  time: '2m ago',
                  isUnread: true,
                ),
                _buildNotificationItem(
                  icon: Icons.payments,
                  iconColor: const Color(0xFFFBBF24), // Amber
                  iconBg: const Color(0xFF451A03),
                  title: 'Payment Overdue',
                  description: 'Invoice INV-2024-081 for ocean freight remains unpaid. Please settle soon.',
                  time: '45m ago',
                  isUnread: false,
                ),
                _buildNotificationItem(
                  icon: Icons.verified,
                  iconColor: const Color(0xFF3B82F6), // Blue
                  iconBg: const Color(0xFF172554),
                  title: 'Customs Cleared',
                  description: 'Your shipment of industrial parts has passed customs in Singapore.',
                  time: '3h ago',
                  isUnread: true,
                ),
                _buildNotificationItem(
                  icon: Icons.sell,
                  iconColor: const Color(0xFF34D399), // Green
                  iconBg: const Color(0xFF064E3B),
                  title: 'New Route: Dubai to Hamburg',
                  description: 'Enjoy 15% off on your first booking for this new weekly air freight route.',
                  time: '5h ago',
                  isUnread: false,
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 20),
                  child: Center(
                    child: Text('YESTERDAY', style: TextStyle(color: Colors.grey, fontSize: 10, letterSpacing: 1.5, fontWeight: FontWeight.bold)),
                  ),
                ),
                _buildNotificationItem(
                  icon: Icons.inventory_2,
                  iconColor: Colors.grey,
                  iconBg: const Color(0xFF374151),
                  title: 'Pickup Confirmed',
                  description: 'The driver has picked up 4 pallets from your warehouse in Berlin.',
                  time: 'Yesterday, 4:30 PM',
                  isUnread: false,
                ),
                _buildNotificationItem(
                  icon: Icons.receipt_long,
                  iconColor: Colors.grey,
                  iconBg: const Color(0xFF374151),
                  title: 'Payment Received',
                  description: 'Payment for Invoice INV-2024-079 has been successfully processed.',
                  time: 'Yesterday, 10:15 AM',
                  isUnread: false,
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabButton(int index, String label) {
    final bool isSelected = _selectedIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedIndex = index;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF1F2937) : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.grey,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _buildNotificationItem({
    required IconData icon,
    required Color iconColor,
    required Color iconBg,
    required String title,
    required String description,
    required String time,
    required bool isUnread,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF111827), // Gray 900
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: iconBg,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: iconColor, size: 20),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
                      ),
                    ),
                    if (isUnread)
                      Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(color: Color(0xFF3B82F6), shape: BoxShape.circle),
                      ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: const TextStyle(color: Colors.grey, fontSize: 12, height: 1.4),
                ),
                const SizedBox(height: 8),
                Text(
                  time,
                  style: TextStyle(color: Colors.grey[600], fontSize: 10),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
