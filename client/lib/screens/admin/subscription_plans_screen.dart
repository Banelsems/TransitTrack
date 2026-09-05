import 'package:flutter/material.dart';
import '../../utils/constants.dart';

class SubscriptionPlansScreen extends StatelessWidget {
  const SubscriptionPlansScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Subscription Plans', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24, color: Colors.white)),
            Text('TransitTrack Super Admin', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
          ],
        ),
        actions: [
          IconButton(icon: const Icon(Icons.history, color: AppColors.primary), onPressed: () {}),
          IconButton(icon: const Icon(Icons.add_circle, color: AppColors.primary), onPressed: () {}),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _buildPlanCard(
              title: 'Standard',
              price: '49',
              subtitle: 'ENTRY LEVEL',
              shipmentLimit: '1,000 / month',
              notifications: 'Email Only',
              isActive: true,
              isPopular: false,
            ),
            const SizedBox(height: 20),
            _buildPlanCard(
              title: 'Pro',
              price: '129',
              subtitle: 'SCALING BUSINESS',
              shipmentLimit: '10,000 / month',
              notifications: 'WhatsApp Alerts',
              isActive: true,
              isPopular: true,
              extraFeature: 'Enabled',
            ),
            const SizedBox(height: 20),
            _buildPlanCard(
              title: 'Premium',
              price: '349',
              subtitle: 'ENTERPRISE GRADE',
              shipmentLimit: 'Ready to link',
              shipmentLabel: 'Custom Domain',
              notifications: '24/7 Priority Access',
              notificationsLabel: 'Support',
              isActive: true,
              isPopular: false,
              shipmentIcon: Icons.language,
              notifIcon: Icons.headset_mic,
            ),
            const SizedBox(height: 20),
            _buildPlanCard(
              title: 'VIP',
              price: '999',
              subtitle: 'FULL WHITE-LABEL',
              shipmentLimit: 'Unlimited',
              notifications: 'Dedicated 1-on-1',
              notificationsLabel: 'Account Manager',
              isActive: false,
              isPopular: false,
              isVip: true,
              shipmentIcon: Icons.all_inclusive,
              notifIcon: Icons.verified_user,
            ),
            const SizedBox(height: 20),
            _buildEditSheetPreview(),
            const SizedBox(height: 40),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: AppColors.background,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.textSecondary,
        type: BottomNavigationBarType.fixed,
        currentIndex: 2, // Plans tab
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.grid_view), label: 'Stats'),
          BottomNavigationBarItem(icon: Icon(Icons.people), label: 'Clients'),
          BottomNavigationBarItem(icon: Icon(Icons.layers), label: 'Plans'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),
        ],
      ),
    );
  }

  Widget _buildPlanCard({
    required String title,
    required String price,
    required String subtitle,
    required String shipmentLimit,
    required String notifications,
    String? shipmentLabel,
    String? notificationsLabel,
    String? extraFeature,
    IconData? shipmentIcon,
    IconData? notifIcon,
    bool isActive = false,
    bool isPopular = false,
    bool isVip = false,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: isVip ? Colors.black : AppColors.cardBackground,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isPopular ? AppColors.primary : Colors.white.withValues(alpha: 0.05),
          width: isPopular ? 2 : 1,
        ),
      ),
      child: Column(
        children: [
          if (isPopular)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 12),
              decoration: const BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
              ),
              alignment: Alignment.centerRight,
              child: const Text(
                'MOST POPULAR',
                style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
              ),
            ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(subtitle, style: TextStyle(color: isPopular ? AppColors.primary : const Color(0xFF3B82F6), fontSize: 10, fontWeight: FontWeight.bold)),
                    Switch(
                      value: isActive,
                      onChanged: (val) {},
                      activeThumbColor: Colors.white,
                      activeTrackColor: const Color(0xFFD97706),
                      inactiveThumbColor: Colors.grey,
                      inactiveTrackColor: Colors.grey.withValues(alpha: 0.3),
                    ),
                  ],
                ),
                Text(title, style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text('\$$price', style: const TextStyle(color: AppColors.primary, fontSize: 32, fontWeight: FontWeight.bold)),
                    const Text(' /mo', style: TextStyle(color: AppColors.textSecondary, fontSize: 14)),
                  ],
                ),
                const SizedBox(height: 24),
                _buildFeatureRow(shipmentIcon ?? Icons.local_shipping, shipmentLabel ?? 'Shipment Limit', shipmentLimit),
                const SizedBox(height: 16),
                _buildFeatureRow(notifIcon ?? Icons.notifications, notificationsLabel ?? 'Notifications', notifications, extra: extraFeature),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        child: Text(isVip ? 'Manage VIP Perks' : 'Edit Pricing', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.05),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(isVip ? Icons.edit : Icons.settings, color: Colors.white),
                    ),
                  ],
                ),
                if (isVip) ...[
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFF451A03),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFB45309).withValues(alpha: 0.3)),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.error_outline, size: 16, color: Color(0xFFF87171)),
                        SizedBox(width: 8),
                        Text('NEW SIGNUPS CURRENTLY DISABLED', style: TextStyle(color: Color(0xFFF87171), fontSize: 10, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureRow(IconData icon, String label, String value, {String? extra}) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: const Color(0xFF1E293B),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: const Color(0xFF64748B), size: 16),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: const TextStyle(color: Color(0xFF64748B), fontSize: 10, fontWeight: FontWeight.bold)),
              const SizedBox(height: 2),
              Text(value, style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
              if (extra != null)
                Text(extra, style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
        if (extra != null)
          const Icon(Icons.check_circle, color: Color(0xFF22C55E), size: 16),
      ],
    );
  }

  Widget _buildEditSheetPreview() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[800],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 20),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Edit Pro Pricing', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
              Text('Done', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 24),
          const Text('MONTHLY PRICE (\$)', style: TextStyle(color: AppColors.textSecondary, fontSize: 10, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF1E293B),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Text('129', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
          ),
          const SizedBox(height: 16),
          const Text('SHIPMENT LIMIT', style: TextStyle(color: AppColors.textSecondary, fontSize: 10, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF1E293B),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Text('10000', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
}
