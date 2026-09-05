import 'package:flutter/material.dart';

class RevenueForecastScreen extends StatefulWidget {
  const RevenueForecastScreen({super.key});

  @override
  State<RevenueForecastScreen> createState() => _RevenueForecastScreenState();
}

class _RevenueForecastScreenState extends State<RevenueForecastScreen> {
  double _churnRate = 2.4;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1E1C16), // Dark brownish black
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const Icon(Icons.arrow_back_ios, color: Color(0xFFD97706), size: 20),
        title: const Column(
          children: [
            Text('STRATEGIC OVERVIEW', style: TextStyle(color: Colors.grey, fontSize: 10, letterSpacing: 1.2)),
            Text('Revenue Forecast', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
          ],
        ),
        centerTitle: true,
        actions: const [
          Icon(Icons.calendar_today, color: Color(0xFFD97706), size: 24),
          SizedBox(width: 16),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '12-MONTH PROJECTION',
                  style: TextStyle(color: Color(0xFFD97706), fontSize: 12, fontWeight: FontWeight.bold),
                ),
                Row(
                  children: [
                    _LegendItem(label: 'ARR', color: Color(0xFFD97706)),
                    SizedBox(width: 12),
                    _LegendItem(label: 'MRR', color: Color(0xFF78350F)),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildChart(),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: _buildMetricCard(
                    'PROJECTED LTV',
                    '\$14.2K',
                    '+12%',
                    const Color(0xFF22C55E),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildMetricCard(
                    'NET RETENTION',
                    '104%',
                    'Stable',
                    const Color(0xFFD97706),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Container(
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
                      const Row(
                        children: [
                          Icon(Icons.auto_graph, color: Color(0xFFD97706), size: 16),
                          SizedBox(width: 8),
                          Text('WHAT-IF SIMULATOR', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: const Color(0xFFD97706),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Text('BETA', style: TextStyle(color: Colors.black, fontSize: 10, fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Expected Churn Rate', style: TextStyle(color: Colors.grey)),
                      Text('${_churnRate.toStringAsFixed(1)}%', style: const TextStyle(color: Color(0xFFD97706), fontWeight: FontWeight.bold)),
                    ],
                  ),
                  SliderTheme(
                    data: SliderTheme.of(context).copyWith(
                      activeTrackColor: const Color(0xFFD97706),
                      inactiveTrackColor: Colors.grey[800],
                      thumbColor: const Color(0xFFD97706),
                      overlayColor: const Color(0xFFD97706).withValues(alpha: 0.2),
                      trackHeight: 4,
                    ),
                    child: Slider(
                      value: _churnRate,
                      min: 0.5,
                      max: 10.0,
                      onChanged: (val) {
                        setState(() {
                          _churnRate = val;
                        });
                      },
                    ),
                  ),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('LOW CHURN (1%)', style: TextStyle(color: Colors.grey, fontSize: 10)),
                      Text('HIGH CHURN (10%)', style: TextStyle(color: Colors.grey, fontSize: 10)),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Center(
                    child: Text(
                      '"Decreasing churn by 0.5% would increase ARR by\n\$142,000 by Q2 2025."',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey, fontSize: 12, fontStyle: FontStyle.italic),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'VIP RENEWALS (NEXT 60 DAYS)',
              style: TextStyle(color: Color(0xFFD97706), fontSize: 12, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            _buildRenewalItem(
              'Global Transit Hub',
              'Expires Sept 12, 2024',
              '\$420k',
              Icons.language,
            ),
            const SizedBox(height: 12),
            _buildRenewalItem(
              'Nexus Logistics',
              'Expires Oct 05, 2024',
              '\$285k',
              Icons.hub,
            ),
            const SizedBox(height: 12),
            _buildRenewalItem(
              'Urban Fleet Solutions',
              'Expires Oct 22, 2024',
              '\$192k',
              Icons.apartment,
            ),
            const SizedBox(height: 24),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: BoxDecoration(
                border: Border.all(color: const Color(0xFFD97706).withValues(alpha: 0.5)),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Center(
                child: Text(
                  'VIEW ALL PENDING RENEWALS',
                  style: TextStyle(color: Color(0xFFD97706), fontWeight: FontWeight.bold, fontSize: 12),
                ),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFF1E1C16),
        selectedItemColor: const Color(0xFFD97706),
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        currentIndex: 1, // Forecast
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.grid_view), label: 'OVERVIEW'),
          BottomNavigationBarItem(icon: Icon(Icons.show_chart), label: 'FORECAST'),
          BottomNavigationBarItem(icon: Icon(Icons.business), label: 'TENANTS'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'SETTINGS'),
        ],
      ),
    );
  }

  Widget _buildChart() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF292524), // Stone 800
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      height: 240,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: List.generate(12, (index) {
          // Simulated growth curve
          double heightFactor = 0.3 + (index * 0.06);
          if (heightFactor > 1.0) heightFactor = 1.0;

          final bool isHighlighted = index == 11; // Last one

          return Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              if (isHighlighted)
                Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFFD97706),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: const Text('\$2.4M ARR', style: TextStyle(color: Colors.black, fontSize: 8, fontWeight: FontWeight.bold)),
                ),
              Container(
                width: 16,
                height: 160 * heightFactor,
                decoration: BoxDecoration(
                  color: isHighlighted ? const Color(0xFFD97706) : const Color(0xFF78350F), // Amber vs Brown
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(2)),
                ),
              ),
              const SizedBox(height: 8),
              if (index % 3 == 0 || index == 11)
                Text(
                  _getMonthLabel(index),
                  style: const TextStyle(color: Colors.grey, fontSize: 8),
                )
              else
                const SizedBox(height: 10), // Placeholder for alignment
            ],
          );
        }),
      ),
    );
  }

  String _getMonthLabel(int index) {
    final List<String> months = ['Q3 24', '', '', 'Q4 24', '', '', 'Q1 25', '', '', 'Q2 25', '', ''];
    if (index < months.length) return months[index];
    return '';
  }

  Widget _buildMetricCard(String title, String value, String change, Color changeColor) {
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
          Text(title, style: const TextStyle(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text(value, style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Row(
            children: [
              Text(change, style: TextStyle(color: changeColor, fontSize: 12, fontWeight: FontWeight.bold)),
              const SizedBox(width: 4),
              Container(
                height: 4,
                width: 40,
                decoration: BoxDecoration(
                  color: changeColor,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRenewalItem(String name, String date, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF292524),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFF0C4A6E), // Dark Blue
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: const Color(0xFF38BDF8), size: 20),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                Text(date, style: const TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(value, style: const TextStyle(color: Color(0xFFD97706), fontWeight: FontWeight.bold)),
              const Text('ARR VALUE', style: TextStyle(color: Colors.grey, fontSize: 10)),
            ],
          ),
        ],
      ),
    );
  }
}

class _LegendItem extends StatelessWidget {
  final String label;
  final Color color;
  const _LegendItem({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 4),
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.bold)),
      ],
    );
  }
}
