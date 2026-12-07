import 'package:flutter/material.dart';
import 'package:flutter_heatmap_calendar/flutter_heatmap_calendar.dart';

class HeatmapSection extends StatelessWidget {
  final Map<DateTime, int> datasets;

  const HeatmapSection({
    Key? key,
    required this.datasets,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Study Activity',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF111827),
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      'Visualizing your commitment over the academic year.',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade600,
                        height: 1.5,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  // Intensity Legend
                  Row(
                    children: [
                      Text(
                        'LESS',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: Colors.grey.shade400,
                          letterSpacing: 0.5,
                        ),
                      ),
                      const SizedBox(width: 6),
                      _buildLegendBox(Colors.grey.shade100),
                      _buildLegendBox(const Color(0xFFD1FAE5)),
                      _buildLegendBox(const Color(0xFF6EE7B7)),
                      _buildLegendBox(const Color(0xFF059669)),
                      _buildLegendBox(const Color(0xFF064E3B)),
                      const SizedBox(width: 6),
                      Text(
                        'MORE',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: Colors.grey.shade400,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 30),
          const SizedBox(height: 12),
          // Heatmap Grid (Scrollable)
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: HeatMap(
                startDate: DateTime(2026, 1, 1),
                endDate: DateTime(2026, 12, 31),
                datasets: datasets,
                colorMode: ColorMode.color,
                defaultColor: Colors.grey.shade100,
                textColor: Colors.grey.shade400,
                showColorTip: false,
                showText: false,
                scrollable: true,
                size: 20,
                fontSize: 10,
                borderRadius: 4,
                margin: const EdgeInsets.all(3),
                colorsets: const {
                  1: Color(0xFF059669),
                },
                onClick: (value) {
                  // Optional: Show details for that day
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  static const _labelStyle = TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.w700,
    color: Color(0xFF9CA3AF),
    letterSpacing: 0.5,
  );

  Widget _buildLegendBox(Color color) {
    return Container(
      width: 12,
      height: 12,
      margin: const EdgeInsets.symmetric(horizontal: 2),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(2),
      ),
    );
  }
}
