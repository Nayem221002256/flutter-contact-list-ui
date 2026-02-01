import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/nayem1_controller.dart';

class Nayem1View extends GetView<Nayem1Controller> {
  const Nayem1View({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF0B1E2D), Color(0xFF102A43)],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text(
                      'Bangladesh vs India',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      'ODI · Dhaka',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.greenAccent.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.greenAccent.withOpacity(0.6)),
                      ),
                      child: const Text(
                        'Live · 2nd Inn',
                        style: TextStyle(color: Colors.greenAccent, fontWeight: FontWeight.w600),
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      'Day/Night · 50 overs',
                      style: TextStyle(color: Colors.white70),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                _chaseCard(),
                const SizedBox(height: 16),
                _teamTile(
                  team: 'Bangladesh',
                  score: '178/3',
                  overs: '38.2 ov',
                  accent: Colors.tealAccent,
                  detail: 'Need 97 runs from 70 balls',
                  highlight: true,
                ),
                const SizedBox(height: 10),
                _teamTile(
                  team: 'India',
                  score: '274/8',
                  overs: '50 ov',
                  accent: Colors.deepOrangeAccent,
                  detail: 'Target set',
                  highlight: false,
                ),
                const SizedBox(height: 18),
                _metricsRow(),
                const SizedBox(height: 18),
                _batterBowlerStrip(),
                const SizedBox(height: 18),
                _recentOvers(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _chaseCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.04),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            'Chase Progress',
            style: TextStyle(color: Colors.white70, fontSize: 13),
          ),
          SizedBox(height: 6),
          Text(
            'Bangladesh need 97 runs in 11.4 overs',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 8),
          LinearProgressIndicator(
            value: 178 / 275,
            backgroundColor: Colors.white12,
            valueColor: AlwaysStoppedAnimation<Color>(Colors.tealAccent),
            minHeight: 6,
          ),
          SizedBox(height: 6),
          Text(
            'Target 275 · Required RR 8.30 · Current RR 4.64',
            style: TextStyle(color: Colors.white70, fontSize: 13),
          ),
        ],
      ),
    );
  }

  Widget _teamTile({
    required String team,
    required String score,
    required String overs,
    required Color accent,
    required String detail,
    required bool highlight,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: highlight ? accent.withOpacity(0.6) : Colors.white12),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: accent.withOpacity(0.2),
            child: Text(
              team.substring(0, 1),
              style: TextStyle(color: accent, fontWeight: FontWeight.w700),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  team,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: highlight ? FontWeight.w700 : FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  detail,
                  style: const TextStyle(color: Colors.white70, fontSize: 12),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                score,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                overs,
                style: const TextStyle(color: Colors.white70, fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _metricsRow() {
    return Row(
      children: [
        _chip('Partnership 56 (48)', Colors.tealAccent),
        const SizedBox(width: 8),
        _chip('Extras 12', Colors.orangeAccent),
        const SizedBox(width: 8),
        _chip('Last 5 overs 45/1', Colors.lightBlueAccent),
      ],
    );
  }

  Widget _chip(String label, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
        decoration: BoxDecoration(
          color: color.withOpacity(0.12),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withOpacity(0.6)),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: color,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _batterBowlerStrip() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white12),
      ),
      child: Column(
        children: [
          Row(
            children: const [
              Expanded(
                child: Text(
                  'Strikers',
                  style: TextStyle(color: Colors.white70, fontSize: 13),
                ),
              ),
              Text(
                'R (B)',
                style: TextStyle(color: Colors.white54, fontSize: 12),
              ),
              SizedBox(width: 16),
              Text(
                '4s',
                style: TextStyle(color: Colors.white54, fontSize: 12),
              ),
              SizedBox(width: 16),
              Text(
                '6s',
                style: TextStyle(color: Colors.white54, fontSize: 12),
              ),
              SizedBox(width: 16),
              Text(
                'SR',
                style: TextStyle(color: Colors.white54, fontSize: 12),
              ),
            ],
          ),
          const SizedBox(height: 10),
          _playerRow('Towhid Hridoy*', '64', '55', '8', '1', '116.3'),
          const SizedBox(height: 8),
          _playerRow('Shakib Al Hasan', '32', '29', '3', '1', '110.3'),
          const Divider(color: Colors.white12, height: 18),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                'Bowler: Jasprit Bumrah',
                style: TextStyle(color: Colors.white70, fontSize: 13),
              ),
              Text(
                '7-0-29-1',
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _playerRow(String name, String runs, String balls, String fours, String sixes, String sr) {
    return Row(
      children: [
        Expanded(
          child: Text(
            name,
            style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600),
          ),
        ),
        Text('$runs ($balls)', style: const TextStyle(color: Colors.white)),
        const SizedBox(width: 16),
        Text(fours, style: const TextStyle(color: Colors.white70)),
        const SizedBox(width: 20),
        Text(sixes, style: const TextStyle(color: Colors.white70)),
        const SizedBox(width: 18),
        Text(sr, style: const TextStyle(color: Colors.white)),
      ],
    );
  }

  Widget _recentOvers() {
    const balls = ['1', '4', '1', '1', '2', 'W', '0', '1', '4', '0', '1', '1'];
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.04),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Last 2 overs',
            style: TextStyle(color: Colors.white70, fontSize: 13),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: balls.map((ball) {
              final bool isWicket = ball == 'W';
              final bool isBoundary = ball == '4';
              Color color = Colors.white70;
              if (isWicket) color = Colors.redAccent;
              if (isBoundary) color = Colors.amberAccent;
              return Container(
                width: 36,
                padding: const EdgeInsets.symmetric(vertical: 8),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isWicket
                      ? Colors.redAccent.withOpacity(0.14)
                      : isBoundary
                          ? Colors.amberAccent.withOpacity(0.14)
                          : Colors.white.withOpacity(0.06),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: color.withOpacity(0.6)),
                ),
                child: Text(
                  ball,
                  style: TextStyle(
                    color: color,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
