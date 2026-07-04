import 'dart:async';

import 'package:flutter/material.dart';

class CheckInHistoryScreen extends StatefulWidget {
  const CheckInHistoryScreen({super.key});

  @override
  State<CheckInHistoryScreen> createState() => _CheckInHistoryScreenState();
}

class _CheckInHistoryScreenState extends State<CheckInHistoryScreen>
    with AutomaticKeepAliveClientMixin {
  static const kBg = Color(0xFF0F0F0F);
  static const kSurface = Color(0xFF1A1A1A);
  static const kBorder = Color(0xFF2A2A2A);
  static const kBrand = Color(0xFFE53E3E);

  final List<Map<String, dynamic>> _scanHistory = [
    {
      'id': 'checkin-001',
      'scanned_at': '2026-07-04T07:42:00Z',
      'method': 'qr',
      'gyms': {
        'name': 'KRATOS Gym Central',
        'address': 'Str. Victoriei 18',
        'city': 'Bucuresti',
      },
    },
    {
      'id': 'checkin-002',
      'scanned_at': '2026-07-03T16:15:00Z',
      'method': 'nfc',
      'gyms': {
        'name': 'KRATOS Gym Nord',
        'address': 'Bd. Pipera 44',
        'city': 'Bucuresti',
      },
    },
    {
      'id': 'checkin-003',
      'scanned_at': '2026-07-01T05:55:00Z',
      'method': 'manual',
      'gyms': {
        'name': 'KRATOS Gym Titan',
        'address': 'Str. Liviu Rebreanu 12',
        'city': 'Bucuresti',
      },
    },
  ];

  bool _isLoading = false;

  @override
  bool get wantKeepAlive => true;

  Future<void> _refreshHistory() async {
    setState(() => _isLoading = true);
    await Future<void>.delayed(const Duration(milliseconds: 650));
    if (mounted) {
      setState(() => _isLoading = false);
    }
  }

  Map<String, List<Map<String, dynamic>>> _groupByDate(
    List<Map<String, dynamic>> list,
  ) {
    final grouped = <String, List<Map<String, dynamic>>>{};

    for (final scan in list) {
      final date = DateTime.parse(scan['scanned_at'] as String).toLocal();
      final key =
          '${date.year.toString().padLeft(4, '0')}-'
          '${date.month.toString().padLeft(2, '0')}-'
          '${date.day.toString().padLeft(2, '0')}';
      grouped.putIfAbsent(key, () => []).add(scan);
    }

    final sortedKeys = grouped.keys.toList()..sort((a, b) => b.compareTo(a));
    return {for (final key in sortedKeys) key: grouped[key]!};
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    final grouped = _groupByDate(_scanHistory);

    return Scaffold(
      backgroundColor: kBg,
      appBar: AppBar(
        title: const Text('Istoric Check-in'),
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator(color: kBrand))
          : RefreshIndicator(
              color: kBrand,
              onRefresh: _refreshHistory,
              child: _scanHistory.isEmpty
                  ? _buildEmptyState()
                  : ListView(
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                      children: [
                        for (final entry in grouped.entries) ...[
                          _dateHeader(entry.key),
                          const SizedBox(height: 8),
                          for (final scan in entry.value) _historyCard(scan),
                          const SizedBox(height: 12),
                        ],
                      ],
                    ),
            ),
    );
  }

  Widget _dateHeader(String ymd) {
    final parts = ymd.split('-').map(int.parse).toList();
    final date = DateTime(parts[0], parts[1], parts[2]);

    return Text(
      _formatRomanianDate(date),
      style: const TextStyle(
        color: Colors.white70,
        fontWeight: FontWeight.w700,
      ),
    );
  }

  Widget _historyCard(Map<String, dynamic> scan) {
    final gym = scan['gyms'] as Map<String, dynamic>;
    final scannedAtUtc = DateTime.parse(scan['scanned_at'] as String);
    final scannedAt = scannedAtUtc.toLocal();
    final time =
        '${scannedAt.hour.toString().padLeft(2, '0')}:'
        '${scannedAt.minute.toString().padLeft(2, '0')}';

    final method = scan['method'] as String? ?? 'qr';
    final methodStyle = _methodStyle(method);

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: kSurface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: kBorder),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: CircleAvatar(
          backgroundColor: methodStyle.color.withValues(alpha: 0.15),
          child: Icon(methodStyle.icon, color: methodStyle.color, size: 22),
        ),
        title: Row(
          children: [
            Expanded(
              child: Text(
                gym['name'] as String,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            _methodBadge(methodStyle),
          ],
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${gym['address']}, ${gym['city']}',
              style: const TextStyle(color: Colors.white60, fontSize: 12),
            ),
            const SizedBox(height: 2),
            Text(
              time,
              style: const TextStyle(color: Colors.white70, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }

  Widget _methodBadge(_MethodStyle methodStyle) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: methodStyle.color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: methodStyle.color.withValues(alpha: 0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(methodStyle.icon, size: 12, color: methodStyle.color),
          const SizedBox(width: 4),
          Text(
            methodStyle.label,
            style: TextStyle(
              color: methodStyle.color,
              fontSize: 10,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  _MethodStyle _methodStyle(String method) {
    switch (method) {
      case 'nfc':
        return const _MethodStyle(
          icon: Icons.nfc,
          color: Color(0xFF10B981),
          label: 'NFC',
        );
      case 'manual':
        return const _MethodStyle(
          icon: Icons.admin_panel_settings,
          color: Color(0xFF8B5CF6),
          label: 'Manual',
        );
      case 'qr':
      default:
        return const _MethodStyle(
          icon: Icons.qr_code_scanner,
          color: kBrand,
          label: 'QR Scan',
        );
    }
  }

  Widget _buildEmptyState() {
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      children: [
        SizedBox(height: MediaQuery.of(context).size.height * 0.2),
        const Center(
          child: Column(
            children: [
              Icon(Icons.history, size: 80, color: Colors.white38),
              SizedBox(height: 16),
              Text(
                'Nicio intrare in istoric',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                  fontSize: 20,
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Vizitele dvs. la sala vor aparea aici',
                style: TextStyle(color: Colors.white70),
              ),
            ],
          ),
        ),
      ],
    );
  }

  String _formatRomanianDate(DateTime date) {
    const months = [
      'ianuarie',
      'februarie',
      'martie',
      'aprilie',
      'mai',
      'iunie',
      'iulie',
      'august',
      'septembrie',
      'octombrie',
      'noiembrie',
      'decembrie',
    ];

    return '${date.day} ${months[date.month - 1]} ${date.year}';
  }
}

class _MethodStyle {
  const _MethodStyle({
    required this.icon,
    required this.color,
    required this.label,
  });

  final IconData icon;
  final Color color;
  final String label;
}
