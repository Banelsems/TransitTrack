import 'package:flutter/material.dart';
import '../../utils/constants.dart';

class GlobalConfigScreen extends StatelessWidget {
  const GlobalConfigScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0E14),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Global System Configuration', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20)),
            Text('Configure core infrastructure and platform parameters', style: TextStyle(color: Colors.grey[500], fontSize: 12)),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20),
            child: Row(
              children: [
                _buildStatusDot('POSTGRES', 'Online', const Color(0xFF10B981)),
                const SizedBox(width: 16),
                _buildStatusDot('REDIS', 'Online', const Color(0xFF10B981)),
                const SizedBox(width: 24),
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.save, size: 16),
                  label: const Text('Save All Changes'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0EA5E9),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Sidebar Navigation (Simulated)
          Container(
            width: 240,
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: Column(
              children: [
                _buildNavItem(Icons.dashboard, 'Dashboard'),
                _buildNavItem(Icons.business, 'Tenants'),
                _buildNavItem(Icons.settings, 'Global Config', isActive: true),
                _buildNavItem(Icons.security, 'Access Control'),
                _buildNavItem(Icons.bar_chart, 'Global Analytics'),
              ],
            ),
          ),

          // Main Content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Maintenance Mode & Health
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 2,
                        child: Container(
                          padding: const EdgeInsets.all(24),
                          decoration: BoxDecoration(
                            color: const Color(0xFF151A23),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.all(8),
                                        decoration: BoxDecoration(color: const Color(0xFFF59E0B).withValues(alpha: 0.1), borderRadius: BorderRadius.circular(8)),
                                        child: const Icon(Icons.build, color: Color(0xFFF59E0B), size: 20),
                                      ),
                                      const SizedBox(width: 16),
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          const Text('MAINTENANCE MODE', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                                          Text('Toggle global platform accessibility', style: TextStyle(color: Colors.grey[500], fontSize: 12)),
                                        ],
                                      ),
                                    ],
                                  ),
                                  Switch(
                                    value: false,
                                    onChanged: (val) {},
                                    activeThumbColor: const Color(0xFFF59E0B),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 24),
                              const Text('CUSTOM MAINTENANCE MESSAGE', style: TextStyle(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.bold)),
                              const SizedBox(height: 8),
                              TextField(
                                maxLines: 3,
                                decoration: InputDecoration(
                                  hintText: 'TransitTrack is currently undergoing scheduled maintenance...',
                                  hintStyle: TextStyle(color: Colors.grey[600]),
                                  filled: true,
                                  fillColor: const Color(0xFF0B0E14),
                                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
                                ),
                                style: const TextStyle(color: Colors.white, fontSize: 13),
                              ),
                              const SizedBox(height: 16),
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFF59E0B).withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(color: const Color(0xFFF59E0B).withValues(alpha: 0.2)),
                                ),
                                child: const Row(
                                  children: [
                                    Icon(Icons.info, color: Color(0xFFF59E0B), size: 16),
                                    SizedBox(width: 12),
                                    Expanded(
                                      child: Text(
                                        'Enabling this will block all tenant access except for authorized Super Admins.',
                                        style: TextStyle(color: Color(0xFFF59E0B), fontSize: 12),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 24),
                      Expanded(
                        flex: 1,
                        child: Container(
                          padding: const EdgeInsets.all(24),
                          decoration: BoxDecoration(
                            color: const Color(0xFF151A23),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('INFRASTRUCTURE HEALTH', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                              const SizedBox(height: 24),
                              _buildHealthRow('Postgres Latency', '12ms', const Color(0xFF10B981)),
                              const SizedBox(height: 16),
                              _buildHealthRow('Redis Cache Hit', '94.2%', const Color(0xFF0EA5E9)),
                              const SizedBox(height: 16),
                              _buildHealthRow('Active Connections', '1,242', Colors.white),
                              const SizedBox(height: 16),
                              _buildHealthRow('Storage Usage', '42%', Colors.white),
                              const SizedBox(height: 24),
                              OutlinedButton(
                                onPressed: () {},
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: Colors.grey[400],
                                  side: BorderSide(color: Colors.white.withValues(alpha: 0.1)),
                                  minimumSize: const Size(double.infinity, 44),
                                ),
                                child: const Text('VIEW INFRASTRUCTURE METRICS'),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // Gateways
                  Row(
                    children: [
                      Expanded(
                        child: _buildConfigCard(
                          'SMTP GATEWAY',
                          Icons.alternate_email,
                          [
                            _buildInputRow('HOST', 'smtp.postmarkapp.com', 'PORT', '587'),
                            const SizedBox(height: 16),
                            const Text('USERNAME', style: TextStyle(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.bold)),
                            const SizedBox(height: 8),
                            _buildInput('api-key-transit-track'),
                            const SizedBox(height: 16),
                            const Text('PASSWORD', style: TextStyle(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.bold)),
                            const SizedBox(height: 8),
                            _buildInput('•••••••••••••••', obscure: true),
                          ],
                          actionLabel: 'Test Connection',
                        ),
                      ),
                      const SizedBox(width: 24),
                      Expanded(
                        child: _buildConfigCard(
                          'STRIPE PAYMENTS API',
                          Icons.payment,
                          [
                            const SizedBox(height: 8), // Spacer to align with host/port row if needed, or just start
                            const Text('PUBLISHABLE KEY', style: TextStyle(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.bold)),
                            const SizedBox(height: 8),
                            _buildInput('pk_live_51Mkh6TIEvS...'),
                            const SizedBox(height: 16),
                            const Text('SECRET KEY', style: TextStyle(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.bold)),
                            const SizedBox(height: 8),
                            _buildInput('•••••••••••••••••••••', obscure: true),
                            const SizedBox(height: 16),
                            const Text('WEBHOOK SECRET', style: TextStyle(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.bold)),
                            const SizedBox(height: 8),
                            _buildInput('•••••••••••••••••••••', obscure: true),
                          ],
                          actionLabel: 'Check API',
                          badge: 'LIVE MODE',
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // Logs
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: const Color(0xFF151A23),
                      borderRadius: BorderRadius.circular(12),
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
                                Icon(Icons.terminal, color: Color(0xFF0EA5E9), size: 20),
                                SizedBox(width: 12),
                                Text('SYSTEM LOGS & ACTIVITY AUDIT', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                              ],
                            ),
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(2),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF0B0E14),
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
                                  ),
                                  child: Row(
                                    children: [
                                      _buildLogTab('ALL', true),
                                      _buildLogTab('ERRORS', false),
                                      _buildLogTab('AUDIT', false),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 16),
                                IconButton(icon: const Icon(Icons.download, size: 18, color: Colors.grey), onPressed: () {}),
                                IconButton(icon: const Icon(Icons.delete_outline, size: 18, color: Colors.grey), onPressed: () {}),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: const Color(0xFF0B0E14),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildLogLine('2023-11-24 14:02:11', 'INFO', 'SuperAdmin (ID: 001) updated SMTP Configuration. Connection test: SUCCESS', const Color(0xFF10B981)),
                              const SizedBox(height: 8),
                              _buildLogLine('2023-11-24 14:05:42', 'AUDIT', 'Tenant \'LogiWorld\' (TEN_492) storage limit adjusted to 500GB.', const Color(0xFF0EA5E9)),
                              const SizedBox(height: 8),
                              _buildLogLine('2023-11-24 14:10:05', 'ERROR', 'Worker thread #04: Database connection timeout (retry 2/3).', const Color(0xFFEF4444)),
                              const SizedBox(height: 8),
                              _buildLogLine('2023-11-24 14:15:21', 'INFO', 'Stripe Webhook \'invoice.paid\' processed for payload_id: _9281XkaL2.', const Color(0xFF10B981)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusDot(String label, String status, Color color) {
    return Row(
      children: [
        Container(width: 8, height: 8, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
        const SizedBox(width: 8),
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.bold)),
        const SizedBox(width: 4),
        Text(status, style: TextStyle(color: color, fontSize: 10)),
      ],
    );
  }

  Widget _buildNavItem(IconData icon, String label, {bool isActive = false}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: BoxDecoration(
        border: isActive ? const Border(left: BorderSide(color: Color(0xFF0EA5E9), width: 3)) : null,
        color: isActive ? const Color(0xFF151A23) : Colors.transparent,
      ),
      child: Row(
        children: [
          Icon(icon, color: isActive ? const Color(0xFF0EA5E9) : Colors.grey[600], size: 20),
          const SizedBox(width: 16),
          Text(label, style: TextStyle(color: isActive ? Colors.white : Colors.grey[500], fontWeight: isActive ? FontWeight.bold : FontWeight.normal)),
        ],
      ),
    );
  }

  Widget _buildHealthRow(String label, String value, Color valueColor) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 13)),
        Text(value, style: TextStyle(color: valueColor, fontWeight: FontWeight.bold, fontSize: 13)),
      ],
    );
  }

  Widget _buildConfigCard(String title, IconData icon, List<Widget> children, {String? actionLabel, String? badge}) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF151A23),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(icon, color: const Color(0xFF0EA5E9), size: 20),
                  const SizedBox(width: 12),
                  Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                ],
              ),
              Row(
                children: [
                  if (badge != null) ...[
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(color: const Color(0xFFF59E0B), borderRadius: BorderRadius.circular(4)),
                      child: Text(badge, style: const TextStyle(color: Colors.black, fontSize: 10, fontWeight: FontWeight.bold)),
                    ),
                    const SizedBox(width: 12),
                  ],
                  if (actionLabel != null)
                    Text(actionLabel, style: const TextStyle(color: Color(0xFF0EA5E9), fontSize: 12, fontWeight: FontWeight.bold)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 24),
          ...children,
        ],
      ),
    );
  }

  Widget _buildInputRow(String label1, String val1, String label2, String val2) {
    return Row(
      children: [
        Expanded(
          flex: 3,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label1, style: const TextStyle(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              _buildInput(val1),
            ],
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          flex: 1,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label2, style: const TextStyle(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              _buildInput(val2),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildInput(String value, {bool obscure = false}) {
    return TextField(
      controller: TextEditingController(text: value),
      obscureText: obscure,
      decoration: InputDecoration(
        filled: true,
        fillColor: const Color(0xFF0B0E14),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        suffixIcon: obscure ? const Icon(Icons.visibility_off, size: 16, color: Colors.grey) : null,
      ),
      style: const TextStyle(color: Colors.white, fontSize: 13, fontFamily: 'monospace'),
    );
  }

  Widget _buildLogTab(String label, bool isActive) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: isActive ? const Color(0xFF0EA5E9) : Colors.transparent,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(label, style: TextStyle(color: isActive ? Colors.white : Colors.grey[500], fontSize: 10, fontWeight: FontWeight.bold)),
    );
  }

  Widget _buildLogLine(String time, String type, String msg, Color color) {
    return RichText(
      text: TextSpan(
        style: const TextStyle(fontSize: 12, fontFamily: 'monospace'),
        children: [
          TextSpan(text: '$time  ', style: TextStyle(color: Colors.grey[600])),
          TextSpan(text: '[$type]  ', style: TextStyle(color: color, fontWeight: FontWeight.bold)),
          TextSpan(text: msg, style: TextStyle(color: Colors.grey[300])),
        ],
      ),
    );
  }
}
