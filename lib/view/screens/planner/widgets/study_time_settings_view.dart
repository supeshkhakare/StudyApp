import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class StudyTimeSettingsView extends StatelessWidget {
  final int availableHours;
  final ValueChanged<int> onAvailableHoursChanged;
  final TimeOfDay startTime;
  final ValueChanged<TimeOfDay> onStartTimeChanged;
  final int sessionDuration;
  final ValueChanged<int> onSessionDurationChanged;
  final int breakDuration;
  final ValueChanged<int> onBreakDurationChanged;

  const StudyTimeSettingsView({
    super.key,
    required this.availableHours,
    required this.onAvailableHoursChanged,
    required this.startTime,
    required this.onStartTimeChanged,
    required this.sessionDuration,
    required this.onSessionDurationChanged,
    required this.breakDuration,
    required this.onBreakDurationChanged,
  });

  String _formatTime(TimeOfDay time) {
    final hour = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
    final minute = time.minute.toString().padLeft(2, '0');
    final period = time.period == DayPeriod.am ? 'AM' : 'PM';
    return '$hour:$minute $period';
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isNarrow = constraints.maxWidth < 460;

        if (isNarrow) {
          return Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: _buildSettingField(
                      label: 'Available Hours/Day',
                      child: _buildNumberInput(
                        value: availableHours,
                        unit: 'hrs',
                        icon: Icons.access_time_rounded,
                        onChanged: onAvailableHoursChanged,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _buildSettingField(
                      label: 'Start Time',
                      child: _buildTimePicker(context),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: _buildSettingField(
                      label: 'Session Duration',
                      child: _buildNumberInput(
                        value: sessionDuration,
                        unit: 'min',
                        icon: Icons.access_time_rounded,
                        onChanged: onSessionDurationChanged,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _buildSettingField(
                      label: 'Break Duration',
                      child: _buildNumberInput(
                        value: breakDuration,
                        unit: 'min',
                        icon: Icons.access_time_rounded,
                        onChanged: onBreakDurationChanged,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          );
        }

        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: _buildSettingField(
                label: 'Available Hours/Day',
                child: _buildNumberInput(
                  value: availableHours,
                  unit: 'hrs',
                  icon: Icons.access_time_rounded,
                  onChanged: onAvailableHoursChanged,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _buildSettingField(
                label: 'Start Time',
                child: _buildTimePicker(context),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _buildSettingField(
                label: 'Session Duration',
                child: _buildNumberInput(
                  value: sessionDuration,
                  unit: 'min',
                  icon: Icons.access_time_rounded,
                  onChanged: onSessionDurationChanged,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _buildSettingField(
                label: 'Break Duration',
                child: _buildNumberInput(
                  value: breakDuration,
                  unit: 'min',
                  icon: Icons.access_time_rounded,
                  onChanged: onBreakDurationChanged,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildSettingField({
    required String label,
    required Widget child,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 10.5,
            fontWeight: FontWeight.w600,
            color: const Color(0xFF64748B),
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 6),
        child,
      ],
    );
  }

  Widget _buildNumberInput({
    required int value,
    required String unit,
    required IconData icon,
    required ValueChanged<int> onChanged,
  }) {
    return Container(
      height: 44,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Row(
        children: [
          Icon(icon, size: 16, color: const Color(0xFF64748B)),
          const SizedBox(width: 6),
          Expanded(
            child: TextFormField(
              initialValue: value.toString(),
              keyboardType: TextInputType.number,
              onChanged: (val) {
                final parsed = int.tryParse(val) ?? value;
                onChanged(parsed);
              },
              style: GoogleFonts.inter(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF0F172A),
              ),
              decoration: const InputDecoration(
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
          Text(
            unit,
            style: GoogleFonts.inter(
              fontSize: 11.5,
              fontWeight: FontWeight.w500,
              color: const Color(0xFF94A3B8),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimePicker(BuildContext context) {
    return InkWell(
      onTap: () async {
        final picked = await showTimePicker(
          context: context,
          initialTime: startTime,
          builder: (context, child) {
            return Theme(
              data: Theme.of(context).copyWith(
                colorScheme: const ColorScheme.light(
                  primary: Color(0xFF7C3AED),
                  onPrimary: Colors.white,
                  onSurface: Color(0xFF0F172A),
                ),
              ),
              child: child!,
            );
          },
        );
        if (picked != null) {
          onStartTimeChanged(picked);
        }
      },
      borderRadius: BorderRadius.circular(12),
      child: Container(
        height: 44,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFE2E8F0)),
        ),
        child: Row(
          children: [
            const Icon(
              Icons.access_time_rounded,
              size: 16,
              color: Color(0xFF64748B),
            ),
            const SizedBox(width: 4),
            Expanded(
              child: Text(
                _formatTime(startTime),
                style: GoogleFonts.inter(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF0F172A),
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const Icon(
              Icons.keyboard_arrow_down_rounded,
              size: 16,
              color: Color(0xFF64748B),
            ),
          ],
        ),
      ),
    );
  }
}
