import 'package:flutter/material.dart';

class SystemStatusScreen extends StatelessWidget {
  const SystemStatusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const greenColor = Color(0xFF00FF00); // Matrix Green
    const darkBg = Color(0xFF051105); // Very dark green/black

    return Scaffold(
      backgroundColor: darkBg,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('TRANSITTRACK', style: TextStyle(color: greenColor, fontWeight: FontWeight.bold, fontSize: 20, letterSpacing: 1.5)),
            Text('SUPER ADMIN • LIVE INFRASTRUCTURE', style: TextStyle(color: Colors.grey[600], fontSize: 10, letterSpacing: 1.2)),
          ],
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: greenColor,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(color: greenColor.withValues(alpha: 0.5), blurRadius: 10, spreadRadius: 2),
              ],
            ),
          ),
          const SizedBox(width: 8),
          const Icon(Icons.notifications_outlined, color: Colors.grey),
          const SizedBox(width: 16),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Gauges Row
            Row(
              children: [
                Expanded(child: _buildGauge('CPU USAGE', 74, greenColor)),
                const SizedBox(width: 16),
                Expanded(child: _buildGauge('RAM LOAD', 88, Colors.orange)),
                const SizedBox(width: 16),
                Expanded(child: _buildGauge('DB CONN.', 32, greenColor)),
              ],
            ),

            const SizedBox(height: 24),

            // Metric History Chart
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF0A1F0A),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: greenColor.withValues(alpha: 0.2)),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Row(
                        children: [
                          Icon(Icons.show_chart, color: greenColor, size: 20),
                          SizedBox(width: 8),
                          Text('METRIC HISTORY (1H)', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                        ],
                      ),
                      Row(
                        children: [
                          _buildLegend('CPU', greenColor),
                          const SizedBox(width: 12),
                          _buildLegend('RAM', Colors.orange),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    height: 200,
                    child: Stack(
                      children: [
                        // Tooltip Box (Simulated)
                        Positioned(
                          right: 40,
                          top: 0,
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: const Color(0xFF051105),
                              borderRadius: BorderRadius.circular(4),
                              border: Border.all(color: Colors.white24),
                            ),
                            child: const Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('14:45:02', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                                SizedBox(height: 4),
                                Row(
                                  children: [
                                    Text('CPU', style: TextStyle(color: greenColor, fontSize: 10)),
                                    SizedBox(width: 8),
                                    Text('64%', style: TextStyle(color: greenColor, fontSize: 10, fontWeight: FontWeight.bold)),
                                  ],
                                ),
                                Row(
                                  children: [
                                    Text('RAM', style: TextStyle(color: Colors.orange, fontSize: 10)),
                                    SizedBox(width: 8),
                                    Text('38%', style: TextStyle(color: Colors.orange, fontSize: 10, fontWeight: FontWeight.bold)),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                        // Chart
                        CustomPaint(
                          size: const Size(double.infinity, 200),
                          painter: MetricsChartPainter(color1: greenColor, color2: Colors.orange),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('14:00', style: TextStyle(color: Colors.grey, fontSize: 10)),
                      Text('14:15', style: TextStyle(color: Colors.grey, fontSize: 10)),
                      Text('14:30', style: TextStyle(color: Colors.grey, fontSize: 10)),
                      Text('14:45', style: TextStyle(color: Colors.grey, fontSize: 10)),
                      Text('NOW', style: TextStyle(color: Colors.grey, fontSize: 10)),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Status Cards
            Row(
              children: [
                Expanded(
                  child: _buildStatusCard(
                    'Redis Cache',
                    '12ms Response',
                    Icons.storage,
                    'HEALTHY',
                    greenColor,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildStatusCard(
                    'Worker Queues',
                    '4 Active / 0 Failed',
                    Icons.dns,
                    'RUNNING',
                    greenColor,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 32),

            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('SYSTEM ALERTS', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16, letterSpacing: 1.2)),
                Text('CLEAR ALL', style: TextStyle(color: greenColor, fontSize: 12, fontWeight: FontWeight.bold)),
              ],
            ),

            const SizedBox(height: 16),

            _buildAlertCard(
              'High Disk I/O detected',
              'Storage cluster node-04 reporting elevated latency during backup cycle.',
              '2m ago',
              Colors.amber,
              Icons.warning_amber,
            ),

            _buildAlertCard(
              'API Latency Spike',
              'Response times for /v3/trackers exceeded 2500ms for 12% of requests.',
              '14m ago',
              const Color(0xFFEF4444),
              Icons.error_outline,
            ),

            _buildAlertCard(
              'Worker Auto-Scaled',
              'Provisioned 2 additional instances of TransitWorker to handle peak traffic.',
              '1h ago',
              greenColor,
              Icons.check_circle_outline,
            ),

            const SizedBox(height: 100),
          ],
        ),
      ),
      floatingActionButton: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: greenColor.withValues(alpha: 0.2),
          shape: BoxShape.circle,
        ),
        child: FloatingActionButton(
          onPressed: () {},
          backgroundColor: greenColor,
          child: const Icon(Icons.flash_on, color: Colors.black),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: darkBg,
        selectedItemColor: greenColor,
        unselectedItemColor: Colors.grey,
        currentIndex: 0,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.dashboard), label: 'DASHBOARD'),
          BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: 'LOGS'),
          BottomNavigationBarItem(icon: Icon(Icons.memory), label: 'NODES'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'CONFIG'),
        ],
      ),
    );
  }

  Widget _buildGauge(String label, int value, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF0A1F0A),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Column(
        children: [
          SizedBox(
            height: 80,
            width: 80,
            child: Stack(
              fit: StackFit.expand,
              children: [
                CircularProgressIndicator(
                  value: value / 100,
                  strokeWidth: 6,
                  backgroundColor: const Color(0xFF152A15),
                  valueColor: AlwaysStoppedAnimation<Color>(color),
                ),
                Center(
                  child: Text(
                    '$value%',
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildLegend(String label, Color color) {
    return Row(
      children: [
        Container(width: 8, height: 8, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
        const SizedBox(width: 6),
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 10)),
      ],
    );
  }

  Widget _buildStatusCard(String title, String subtitle, IconData icon, String badge, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF0A1F0A),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(icon, color: color, size: 24),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(badge, style: TextStyle(color: color, fontSize: 8, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          Text(subtitle, style: const TextStyle(color: Colors.grey, fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildAlertCard(String title, String desc, String time, Color color, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF0A1F0A),
        borderRadius: BorderRadius.circular(16),
        border: Border(left: BorderSide(color: color, width: 3)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
                    Text(time, style: const TextStyle(color: Colors.grey, fontSize: 10)),
                  ],
                ),
                const SizedBox(height: 4),
                Text(desc, style: const TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class MetricsChartPainter extends CustomPainter {
  final Color color1;
  final Color color2;

  MetricsChartPainter({required this.color1, required this.color2});

  @override
  void paint(Canvas canvas, Size size) {
    final paint1 = Paint()
      ..color = color1
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    final paint2 = Paint()
      ..color = color2
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    final path1 = Path();
    final path2 = Path();

    // Generate random-looking smooth curves
    path1.moveTo(0, size.height * 0.8);
    path2.moveTo(0, size.height * 0.9);

    final points = [
      Offset(size.width * 0.2, size.height * 0.8),
      Offset(size.width * 0.3, size.height * 0.6),
      Offset(size.width * 0.4, size.height * 0.8),
      Offset(size.width * 0.5, size.height * 0.6),
      Offset(size.width * 0.6, size.height * 0.8),
      Offset(size.width * 0.7, size.height * 0.5),
      Offset(size.width * 0.8, size.height * 0.8),
      Offset(size.width * 0.9, size.height * 0.4),
      Offset(size.width, size.height * 0.3),
    ];

    final points2 = [
      Offset(size.width * 0.2, size.height * 0.9),
      Offset(size.width * 0.3, size.height * 0.85),
      Offset(size.width * 0.4, size.height * 0.88),
      Offset(size.width * 0.5, size.height * 0.82),
      Offset(size.width * 0.6, size.height * 0.83),
      Offset(size.width * 0.7, size.height * 0.85),
      Offset(size.width * 0.8, size.height * 0.8),
      Offset(size.width * 0.9, size.height * 0.75),
      Offset(size.width, size.height * 0.7),
    ];

    // Simple cubic bezier interpolation for smoothness
    for (int i = 0; i < points.length; i++) {
       // Just connecting lines for simplicity in this demo, usually would use cubicTo
       // Using cubicTo for smoother look:
       final prev = i == 0 ? Offset(0, size.height * 0.8) : points[i-1];
       final curr = points[i];
       final cp1 = Offset((prev.dx + curr.dx) / 2, prev.dy);
       final cp2 = Offset((prev.dx + curr.dx) / 2, curr.dy);
       path1.cubicTo(cp1.dx, cp1.dy, cp2.dx, cp2.dy, curr.dx, curr.dy);
    }

    for (int i = 0; i < points2.length; i++) {
       final prev = i == 0 ? Offset(0, size.height * 0.9) : points2[i-1];
       final curr = points2[i];
       final cp1 = Offset((prev.dx + curr.dx) / 2, prev.dy);
       final cp2 = Offset((prev.dx + curr.dx) / 2, curr.dy);
       path2.cubicTo(cp1.dx, cp1.dy, cp2.dx, cp2.dy, curr.dx, curr.dy);
    }

    // Dashed vertical line at 75%
    final dashPaint = Paint()
      ..color = color1.withValues(alpha: 0.5)
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;

    final dashPath = Path();
    for (double i = 0; i < size.height; i += 5) {
      dashPath.moveTo(size.width * 0.75, i);
      dashPath.lineTo(size.width * 0.75, i + 2);
    }
    canvas.drawPath(dashPath, dashPaint);

    // Draw dot on the line
    canvas.drawCircle(Offset(size.width * 0.75, size.height * 0.55), 4, Paint()..color = color1);

    canvas.drawPath(path1, paint1);
    canvas.drawPath(path2, paint2);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
