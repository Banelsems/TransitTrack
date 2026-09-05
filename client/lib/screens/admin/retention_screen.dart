import 'package:flutter/material.dart';

class RetentionScreen extends StatelessWidget {
  const RetentionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1E1C16), // Dark brownish black background
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Retention', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24, color: Colors.white)),
            Text('TransitTrack Super Admin', style: TextStyle(fontSize: 12, color: Color(0xFFD97706))), // Amber
          ],
        ),
        actions: [
          _buildHeaderIcon(Icons.calendar_today),
          const SizedBox(width: 12),
          _buildHeaderIcon(Icons.notifications_none),
          const SizedBox(width: 16),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: _buildMetricCard(
                    'CURRENT CHURN',
                    '2.4%',
                    '↓ 0.3%',
                    const Color(0xFF22C55E), // Green
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildMetricCard(
                    'AVG LIFETIME',
                    '14.2',
                    'MONTHS',
                    Colors.white.withValues(alpha: 0.5),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Retention Cohorts',
                  style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Text(
                  'Full Data >',
                  style: TextStyle(color: Color(0xFFD97706), fontSize: 14, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildCohortsGrid(),
            const SizedBox(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Risk of Churn',
                  style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFF7F1D1D), // Dark Red bg
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: const Text(
                    '8 CRITICAL',
                    style: TextStyle(color: Color(0xFFF87171), fontSize: 10, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildRiskItem(
              'Metro Logistics Inc.',
              'Inactive 16d',
              'Auto-Renew Off',
              const Color(0xFF7F1D1D), // Red bg for tag
              const Color(0xFFF87171), // Red text for tag
            ),
            const SizedBox(height: 12),
            _buildRiskItem(
              'SwiftTrans Solutions',
              'Inactive 14d',
              'Enterprise Plan',
              const Color(0xFF78350F), // Brown bg
              const Color(0xFFD97706), // Amber text
            ),
            const SizedBox(height: 32),
            const Text(
              'Cancellation Reasons',
              style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            _buildCancellationReasons(),
            const SizedBox(height: 32),
            const Text(
              'Direct Feedback',
              style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            _buildFeedbackCard(),
            const SizedBox(height: 20),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFF1E1C16),
        selectedItemColor: const Color(0xFFD97706), // Amber
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        currentIndex: 2, // Retention
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.grid_view), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.people), label: 'Tenants'),
          BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: 'Retention'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),
        ],
      ),
    );
  }

  Widget _buildHeaderIcon(IconData icon) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: const Color(0xFF292524), // Stone 800
        shape: BoxShape.circle,
        border: Border.all(color: const Color(0xFFD97706).withValues(alpha: 0.3)),
      ),
      child: Icon(icon, color: const Color(0xFFD97706), size: 20),
    );
  }

  Widget _buildMetricCard(String title, String value, String subValue, Color subColor) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF292524),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(color: Colors.white.withValues(alpha: 0.5), fontSize: 10, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Text(
                value,
                style: const TextStyle(color: Color(0xFFD97706), fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(width: 8),
              Text(
                subValue,
                style: TextStyle(color: subColor, fontSize: 12, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Container(
            height: 4,
            width: 80,
            decoration: BoxDecoration(
              color: const Color(0xFFD97706),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCohortsGrid() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF292524),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Column(
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('COHORT', style: TextStyle(color: Colors.grey, fontSize: 10)),
              Text('M0', style: TextStyle(color: Colors.grey, fontSize: 10)),
              Text('M1', style: TextStyle(color: Colors.grey, fontSize: 10)),
              Text('M2', style: TextStyle(color: Colors.grey, fontSize: 10)),
              Text('M3', style: TextStyle(color: Colors.grey, fontSize: 10)),
              Text('M4', style: TextStyle(color: Colors.grey, fontSize: 10)),
              Text('M5', style: TextStyle(color: Colors.grey, fontSize: 10)),
            ],
          ),
          const SizedBox(height: 12),
          _buildCohortRow('Jan \'24', ['100%', '94%', '91%', '88%', '85%', '82%']),
          const SizedBox(height: 8),
          _buildCohortRow('Feb \'24', ['100%', '92%', '89%', '84%', '80%', '']),
          const SizedBox(height: 8),
          _buildCohortRow('Mar \'24', ['100%', '85%', '81%', '77%', '', '']),
        ],
      ),
    );
  }

  Widget _buildCohortRow(String month, List<String> values) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        SizedBox(
          width: 40,
          child: Text(month, style: const TextStyle(color: Colors.grey, fontSize: 10)),
        ),
        ...values.map((val) {
          if (val.isEmpty) {
            return Container(
              width: 36,
              height: 24,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.white10),
                borderRadius: BorderRadius.circular(4),
              ),
            );
          }
          // Opacity based on value (simulated)
          final opacity = double.tryParse(val.replaceAll('%', '')) ?? 0;
          return Container(
            width: 36,
            height: 24,
            decoration: BoxDecoration(
              color: const Color(0xFFD97706).withValues(alpha: (opacity / 120 + 0.2)),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Center(
              child: Text(
                val,
                style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
              ),
            ),
          );
        }),
      ],
    );
  }

  Widget _buildRiskItem(String name, String tag1, String tag2, Color tag1Bg, Color tag1Text) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF292524),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFD97706).withValues(alpha: 0.2)),
      ),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 20,
            backgroundImage: NetworkImage('https://i.pravatar.cc/100'), // Placeholder
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: tag1Bg,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        tag1,
                        style: TextStyle(color: tag1Text, fontSize: 10, fontWeight: FontWeight.bold),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        tag2,
                        style: TextStyle(color: Colors.white.withValues(alpha: 0.6), fontSize: 10),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFFD97706),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.email_outlined, color: Colors.white, size: 16),
          ),
        ],
      ),
    );
  }

  Widget _buildCancellationReasons() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF292524),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          _buildReasonBar('Pricing / Budget', '42%', 0.42),
          const SizedBox(height: 16),
          _buildReasonBar('Missing Features', '28%', 0.28),
          const SizedBox(height: 16),
          _buildReasonBar('Switching to Competitor', '18%', 0.18),
          const SizedBox(height: 16),
          _buildReasonBar('Poor User Experience', '12%', 0.12),
        ],
      ),
    );
  }

  Widget _buildReasonBar(String label, String percent, double value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: const TextStyle(color: Colors.white, fontSize: 12)),
            Text(percent, style: const TextStyle(color: Color(0xFFD97706), fontSize: 12, fontWeight: FontWeight.bold)),
          ],
        ),
        const SizedBox(height: 8),
        Stack(
          children: [
            Container(
              height: 8,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            FractionallySizedBox(
              widthFactor: value,
              child: Container(
                height: 8,
                decoration: BoxDecoration(
                  color: const Color(0xFFD97706),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildFeedbackCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF292524),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFD97706).withValues(alpha: 0.2)),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '"We loved the route optimization, but the monthly cost became too high for our fleet size. We might return once we scale."',
            style: TextStyle(color: Colors.white70, fontStyle: FontStyle.italic, height: 1.4),
          ),
          SizedBox(height: 16),
          Row(
            children: [
              Icon(Icons.person, size: 16, color: Color(0xFFD97706)),
              SizedBox(width: 8),
              Text(
                'Atlas Shipping Group • 2h ago',
                style: TextStyle(color: Color(0xFFD97706), fontSize: 12, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
