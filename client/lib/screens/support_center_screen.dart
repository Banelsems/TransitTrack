import 'package:flutter/material.dart';

class SupportCenterScreen extends StatelessWidget {
  const SupportCenterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1E1C16),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Support Center', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20)),
            Text('Tenant Portal', style: TextStyle(color: const Color(0xFFF59E0B).withValues(alpha: 0.8), fontSize: 10, fontWeight: FontWeight.bold)),
          ],
        ),
        actions: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: const Color(0xFFF59E0B).withValues(alpha: 0.2), shape: BoxShape.circle),
            child: const Icon(Icons.add, color: Color(0xFFF59E0B)),
          ),
          const SizedBox(width: 20),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.confirmation_number, color: Colors.black),
                label: const Text('Create New Ticket', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 16)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFF59E0B),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),
            const SizedBox(height: 32),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('MY ACTIVE TICKETS', style: TextStyle(color: const Color(0xFFF59E0B).withValues(alpha: 0.8), fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(color: const Color(0xFF78350F), borderRadius: BorderRadius.circular(4)),
                  child: const Text('3 Active', style: TextStyle(color: Color(0xFFF59E0B), fontSize: 10, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
            const SizedBox(height: 16),

            _buildTicketCard(
              'OPEN', const Color(0xFFF59E0B),
              'API Connection Issue',
              'We are receiving a 401 error on the webhook callback endpoint despite valid credentials...',
              'Today, 09:42 AM',
              'Last updated 15m ago',
            ),

            _buildTicketCard(
              'IN PROGRESS', const Color(0xFF3B82F6),
              'Billing Dispute - Inv #4029',
              'The admin is currently reviewing the weight discrepancy reported for the Dubai-Rotterdam...',
              'Oct 24, 2023',
              '2 Messages',
              icon: Icons.chat_bubble_outline,
            ),

            _buildTicketCard(
              'RESOLVED', const Color(0xFF10B981),
              'New User Onboarding',
              'Account verified and permissions set for regional manager profile. This ticket is now...',
              'Oct 20, 2023',
              'Closed on Oct 21',
              icon: Icons.check_circle_outline,
            ),

            const SizedBox(height: 32),
            Text('HELP DOCUMENTATION', style: TextStyle(color: const Color(0xFFF59E0B).withValues(alpha: 0.8), fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(child: _buildHelpTile(Icons.menu_book, 'Knowledge Base')),
                const SizedBox(width: 16),
                Expanded(child: _buildHelpTile(Icons.code, 'API Documentation')),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(child: _buildHelpTile(Icons.wifi, 'System Status')),
                const SizedBox(width: 16),
                Expanded(child: _buildHelpTile(Icons.headset_mic, 'Live Chat')),
              ],
            ),

            const SizedBox(height: 32),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF451A03).withValues(alpha: 0.4),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFF59E0B).withValues(alpha: 0.2)),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(color: const Color(0xFF78350F), borderRadius: BorderRadius.circular(8)),
                    child: const Icon(Icons.auto_fix_high, color: Color(0xFFF59E0B)),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Need instant help?', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                        const SizedBox(height: 4),
                        Text('Our AI assistant can solve 80% of common technical integration issues instantly.', style: TextStyle(color: Colors.grey[400], fontSize: 12)),
                        const SizedBox(height: 12),
                        const Text('Start Quick Diagnostic', style: TextStyle(color: Color(0xFFF59E0B), fontWeight: FontWeight.bold, decoration: TextDecoration.underline)),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFF1E1C16),
        selectedItemColor: const Color(0xFFF59E0B),
        unselectedItemColor: Colors.grey,
        currentIndex: 2,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.dashboard), label: 'Dashboard'),
          BottomNavigationBarItem(icon: Icon(Icons.local_shipping), label: 'Shipments'),
          BottomNavigationBarItem(icon: Icon(Icons.support_agent), label: 'Support'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),
        ],
      ),
    );
  }

  Widget _buildTicketCard(String status, Color statusColor, String title, String desc, String date, String footer, {IconData? icon}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF292524),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(color: statusColor.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(4)),
                child: Text(status, style: TextStyle(color: statusColor, fontSize: 10, fontWeight: FontWeight.bold)),
              ),
              Text(date, style: TextStyle(color: Colors.grey[500], fontSize: 10)),
            ],
          ),
          const SizedBox(height: 12),
          Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 8),
          Text(desc, style: TextStyle(color: Colors.grey[400], fontSize: 12)),
          const SizedBox(height: 16),
          Row(
            children: [
              Icon(icon ?? Icons.history, color: Colors.grey[600], size: 14),
              const SizedBox(width: 6),
              Text(footer, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildHelpTile(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 24),
      decoration: BoxDecoration(
        color: const Color(0xFF292524),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: const Color(0xFFF59E0B).withValues(alpha: 0.1), shape: BoxShape.circle),
            child: Icon(icon, color: const Color(0xFFF59E0B), size: 24),
          ),
          const SizedBox(height: 12),
          Text(label, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
        ],
      ),
    );
  }
}
