import 'package:flutter/material.dart';

class SecurityAuditScreen extends StatelessWidget {
  const SecurityAuditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1E1C16), // Dark Brown/Black
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const CircleAvatar(
          backgroundColor: Color(0xFF292524),
          child: Icon(Icons.arrow_back_ios_new, color: Color(0xFFD97706), size: 18),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Security Audit', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20, color: Colors.white)),
            Text('REAL-TIME MONITORING', style: TextStyle(fontSize: 10, color: const Color(0xFFD97706).withValues(alpha: 0.8), fontWeight: FontWeight.bold, letterSpacing: 1.2)),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Row(
              children: [
                Container(width: 8, height: 8, decoration: const BoxDecoration(color: Color(0xFFD97706), shape: BoxShape.circle)),
                const SizedBox(width: 6),
                const Text('Live', style: TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Map Card
            Container(
              height: 200,
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF292524), Color(0xFF1C1917)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
              ),
              child: Stack(
                children: [
                  // Mock Map Dots
                  Positioned(top: 40, left: 60, child: _buildMapDot(Colors.red.withValues(alpha: 0.5))),
                  Positioned(top: 80, right: 80, child: _buildMapDot(const Color(0xFFD97706))),
                  Positioned(bottom: 60, left: 120, child: _buildMapDot(Colors.red.withValues(alpha: 0.3))),

                  Positioned(
                    top: 16, left: 16,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(color: Colors.red.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(4)),
                      child: const Row(
                        children: [
                          Icon(Icons.location_on, color: Colors.red, size: 12),
                          SizedBox(width: 4),
                          Text('3 ACTIVE THREATS', style: TextStyle(color: Colors.red, fontSize: 10, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    top: 16, right: 16,
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(8)),
                      child: const Icon(Icons.fullscreen, color: Colors.grey, size: 16),
                    ),
                  ),
                  const Center(
                    child: Text('300x300', style: TextStyle(color: Colors.white10, fontSize: 24, fontFamily: 'monospace')),
                  ),

                  const Positioned(
                    bottom: 16, left: 16, right: 16,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Suspicious Logins (24h)', style: TextStyle(color: Colors.grey, fontSize: 10)),
                            Text('124', style: TextStyle(color: Color(0xFFD97706), fontSize: 24, fontWeight: FontWeight.bold)),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text('Failed Attempts', style: TextStyle(color: Colors.grey, fontSize: 10)),
                            Text('42', style: TextStyle(color: Color(0xFFEF4444), fontSize: 24, fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Search IP or Admin...',
                      hintStyle: TextStyle(color: Colors.grey[600]),
                      prefixIcon: Icon(Icons.search, color: Colors.grey[600]),
                      filled: true,
                      fillColor: const Color(0xFF292524),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                      contentPadding: const EdgeInsets.symmetric(vertical: 0),
                    ),
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(color: const Color(0xFF292524), borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFD97706))),
                  child: const Icon(Icons.tune, color: Color(0xFFD97706)),
                ),
              ],
            ),

            const SizedBox(height: 24),
            const Text('RECENT ACTIVITIES', style: TextStyle(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
            const SizedBox(height: 16),

            _buildActivityCard(
              user: 'Marcus Chen',
              role: 'Regional Director',
              location: 'Moscow, RU',
              device: 'Windows • Chrome',
              ip: '95.161.224.12',
              time: '2m ago',
              isThreat: true,
              imageColor: Colors.blue,
            ),

            const SizedBox(height: 16),

            _buildActivityCard(
              user: 'Sarah Jenkins',
              role: 'Transit Manager',
              location: 'Chicago, US',
              device: 'iPhone 15 • Safari',
              ip: '67.142.21.109',
              time: '14m ago',
              isNewDevice: true,
              imageColor: Colors.purple,
            ),

            const SizedBox(height: 16),

            _buildActivityCard(
              user: 'Unknown User',
              role: 'Failed Authentication',
              ip: '185.22.174.91',
              time: '45m ago',
              isAuthFail: true,
              error: 'WRONG PASSWORD (3x)',
              imageColor: Colors.grey,
            ),

            const SizedBox(height: 100), // Space for bottom bar
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          color: Color(0xFF1E1C16),
          border: Border(top: BorderSide(color: Colors.white10)),
        ),
        child: Row(
          children: [
            const Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('SYSTEM STATUS', style: TextStyle(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.bold)),
                Text('SECURED', style: TextStyle(color: Color(0xFFD97706), fontWeight: FontWeight.bold)),
              ],
            ),
            const Spacer(),
            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.phone_iphone, size: 16, color: Colors.black),
              label: const Text('GENERATE REPORT', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFF59E0B),
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMapDot(Color color) {
    return Container(
      width: 12,
      height: 12,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        boxShadow: [BoxShadow(color: color.withValues(alpha: 0.5), blurRadius: 10, spreadRadius: 2)],
      ),
    );
  }

  Widget _buildActivityCard({
    required String user,
    required String role,
    String? location,
    String? device,
    required String ip,
    required String time,
    bool isThreat = false,
    bool isNewDevice = false,
    bool isAuthFail = false,
    String? error,
    required Color imageColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF292524),
        borderRadius: BorderRadius.circular(16),
        border: Border(left: BorderSide(color: isThreat ? const Color(0xFFEF4444) : (isAuthFail ? Colors.grey : const Color(0xFFF59E0B)), width: 4)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(backgroundColor: imageColor, child: Icon(isAuthFail ? Icons.person_off : Icons.person, color: Colors.white)),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(user, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  Text(role, style: TextStyle(color: isAuthFail ? const Color(0xFFEF4444) : Colors.grey, fontSize: 12, fontStyle: FontStyle.italic)),
                ],
              ),
              const Spacer(),
              Text(time, style: const TextStyle(color: Colors.grey, fontSize: 12)),
            ],
          ),
          const SizedBox(height: 16),
          if (!isAuthFail)
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('LOCATION', style: TextStyle(color: Colors.grey, fontSize: 10)),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          // Flag placeholder
                          Container(width: 12, height: 8, color: Colors.white),
                          const SizedBox(width: 6),
                          Text(location!, style: const TextStyle(color: Colors.white, fontSize: 12)),
                        ],
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('DEVICE', style: TextStyle(color: Colors.grey, fontSize: 10)),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(Icons.devices, size: 12, color: Colors.grey[400]),
                          const SizedBox(width: 6),
                          Text(device!, style: const TextStyle(color: Colors.white, fontSize: 12)),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('IP ADDRESS', style: TextStyle(color: Colors.grey, fontSize: 10)),
                  Text(ip, style: TextStyle(color: isAuthFail ? const Color(0xFFEF4444) : const Color(0xFFD97706), fontFamily: 'monospace')),
                ],
              ),
              if (isThreat)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(color: const Color(0xFF451A03), borderRadius: BorderRadius.circular(4), border: Border.all(color: const Color(0xFFEF4444).withValues(alpha: 0.3))),
                  child: const Text('UNKNOWN IP', style: TextStyle(color: Color(0xFFEF4444), fontSize: 10, fontWeight: FontWeight.bold)),
                ),
              if (isNewDevice)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(color: const Color(0xFF451A03), borderRadius: BorderRadius.circular(4), border: Border.all(color: const Color(0xFFD97706).withValues(alpha: 0.3))),
                  child: const Text('NEW DEVICE', style: TextStyle(color: Color(0xFFD97706), fontSize: 10, fontWeight: FontWeight.bold)),
                ),
              if (isAuthFail)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    const Text('ERROR', style: TextStyle(color: Colors.grey, fontSize: 10)),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(color: const Color(0xFF451A03), borderRadius: BorderRadius.circular(4)),
                      child: Text(error!, style: const TextStyle(color: Color(0xFFEF4444), fontSize: 10, fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
            ],
          ),
          if (isThreat) ...[
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFEF4444), foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
                    child: const Text('FORCE LOGOUT', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(foregroundColor: const Color(0xFFEF4444), side: const BorderSide(color: Color(0xFFEF4444)), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
                    child: const Text('BLACKLIST IP', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                  ),
                ),
              ],
            ),
          ],
          if (isNewDevice) ...[
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(foregroundColor: const Color(0xFFD97706), side: const BorderSide(color: Color(0xFFD97706)), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
                    child: const Text('VERIFY ACTIVITY', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(8), border: Border.all(color: Colors.grey.withValues(alpha: 0.3))),
                  child: const Icon(Icons.more_horiz, color: Colors.grey, size: 20),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
