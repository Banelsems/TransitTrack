import 'package:flutter/material.dart';

class TenantInspectorScreen extends StatelessWidget {
  const TenantInspectorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const goldColor = Color(0xFFF59E0B);

    return Scaffold(
      backgroundColor: const Color(0xFF1E1C16), // Dark brown/black
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const BackButton(color: goldColor),
        title: const Column(
          children: [
            Text('TENANT INSPECTOR', style: TextStyle(color: goldColor, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
            Text('Global Logistics Inc.', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
          ],
        ),
        centerTitle: true,
        actions: [
          IconButton(icon: const Icon(Icons.info_outline, color: goldColor), onPressed: () {}),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Usage Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF292524),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(color: goldColor.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(20)),
                        child: const Row(
                          children: [
                            Icon(Icons.circle, color: goldColor, size: 8),
                            SizedBox(width: 8),
                            Text('Active - VIP Plan', style: TextStyle(color: goldColor, fontSize: 12, fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),
                      const Text('85%', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('ID: T-8829-XLF', style: TextStyle(color: Colors.grey[500], fontSize: 12)),
                      Text('MONTHLY USAGE', style: TextStyle(color: Colors.grey[500], fontSize: 10, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('850 / 1000 packages', style: TextStyle(color: Colors.grey[500], fontSize: 12)),
                      const Text('150 Left', style: TextStyle(color: goldColor, fontSize: 12, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: 0.85,
                      minHeight: 8,
                      backgroundColor: Colors.grey[800],
                      color: goldColor,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text('Resets in 12 days (Oct 24)', style: TextStyle(color: Colors.grey[600], fontSize: 10, fontStyle: FontStyle.italic)),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Actions
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: goldColor,
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    ),
                    child: const Column(
                      children: [
                        Icon(Icons.login, color: Colors.black),
                        SizedBox(height: 8),
                        Text('Login as Tenant', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    decoration: BoxDecoration(
                      color: const Color(0xFF292524),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text('FORCE SUSPEND', style: TextStyle(color: Colors.grey[400], fontSize: 10, fontWeight: FontWeight.bold)),
                            const SizedBox(width: 8),
                            Switch(
                              value: false,
                              onChanged: (val) {},
                              activeThumbColor: Colors.red,
                              trackColor: WidgetStateProperty.all(Colors.grey[800]),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        const Text('Critical Action', style: TextStyle(color: Color(0xFFEF4444), fontSize: 10)),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 32),

            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(Icons.history, color: goldColor),
                    SizedBox(width: 8),
                    Text('Activity Log', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
                  ],
                ),
                Row(
                  children: [
                    Text('Filter', style: TextStyle(color: goldColor, fontWeight: FontWeight.bold)),
                    Icon(Icons.filter_list, color: goldColor, size: 16),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 16),

            _buildLogItem(
              Icons.person_add, const Color(0xFFF59E0B),
              'New admin added',
              'Authorized: admin_042',
              'USER: ADM-9022',
              '2M AGO',
            ),
            _buildLogItem(
              Icons.sell, Colors.blue,
              'Price list updated',
              'Updated EU-Standard Tariff v2.1',
              'USER: MNG-4410',
              '1H AGO',
            ),
            _buildLogItem(
              Icons.warning, const Color(0xFFEF4444),
              'Failed payment attempt',
              'Visa ending in 4242 rejected by gateway',
              'SYSTEM: AUTO-BILL',
              '4H AGO',
              isError: true,
            ),
            _buildLogItem(
              Icons.layers, Colors.grey,
              'Bulk status update',
              '42 shipments moved to \'Transit\'',
              'USER: OPS-0012',
              'OCT 11, 23:10',
            ),
            _buildLogItem(
              Icons.security, const Color(0xFFD97706), // Darker gold
              'Tenant security scan',
              'No anomalies detected during daily check',
              'SYSTEM: AUDITOR',
              'OCT 11, 09:00',
            ),

            const SizedBox(height: 24),
            Center(
              child: Text('End of logs for the last 30 days.', style: TextStyle(color: Colors.grey[600], fontSize: 12)),
            ),
            const Center(
              child: Text('Load Archive', style: TextStyle(color: goldColor, fontWeight: FontWeight.bold, decoration: TextDecoration.underline)),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFF1E1C16),
        selectedItemColor: goldColor,
        unselectedItemColor: Colors.grey,
        currentIndex: 1,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.dashboard), label: 'Dash'),
          BottomNavigationBarItem(icon: Icon(Icons.business), label: 'Tenants'),
          BottomNavigationBarItem(icon: Icon(Icons.analytics), label: 'Reports'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),
        ],
      ),
    );
  }

  Widget _buildLogItem(IconData icon, Color color, String title, String subtitle, String user, String time, {bool isError = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            child: Icon(icon, color: Colors.black, size: 16),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(title, style: TextStyle(color: isError ? const Color(0xFFEF4444) : Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                    Text(time, style: TextStyle(color: Colors.grey[500], fontSize: 10)),
                  ],
                ),
                const SizedBox(height: 4),
                Text(subtitle, style: TextStyle(color: Colors.grey[400], fontSize: 12, fontStyle: FontStyle.italic)),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFF451A03),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(user, style: const TextStyle(color: Color(0xFFF59E0B), fontSize: 10, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
