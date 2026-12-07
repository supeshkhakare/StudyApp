import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../data/models/planner_config_model.dart';

class SubjectConfigRow extends StatelessWidget {
  final PlannerSubjectConfig config;
  final VoidCallback onDelete;
  final ValueChanged<String> onNameChanged;
  final ValueChanged<SubjectDifficulty> onDifficultyChanged;
  final ValueChanged<int> onPercentageChanged;

  const SubjectConfigRow({
    super.key,
    required this.config,
    required this.onDelete,
    required this.onNameChanged,
    required this.onDifficultyChanged,
    required this.onPercentageChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isNarrow = constraints.maxWidth < 420;

          if (isNarrow) {
            return Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFF1F5F9)),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(child: _buildSubjectNameField()),
                      const SizedBox(width: 8),
                      _buildDeleteButton(),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(flex: 5, child: _buildDifficultyDropdown()),
                      const SizedBox(width: 8),
                      Expanded(flex: 5, child: _buildPercentageField()),
                    ],
                  ),
                ],
              ),
            );
          }

          return Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // 1. Subject Name field
              Expanded(
                flex: 4,
                child: _buildSubjectNameField(),
              ),

              const SizedBox(width: 8),

              // 2. Difficulty dropdown
              Expanded(
                flex: 3,
                child: _buildDifficultyDropdown(),
              ),

              const SizedBox(width: 8),

              // 3. Preparation percentage field
              Expanded(
                flex: 3,
                child: _buildPercentageField(),
              ),

              const SizedBox(width: 4),

              // 4. Trash / delete button
              _buildDeleteButton(),
            ],
          );
        },
      ),
    );
  }

  Widget _buildSubjectNameField() {
    return Container(
      height: 44,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      alignment: Alignment.centerLeft,
      child: TextFormField(
        initialValue: config.name,
        onChanged: onNameChanged,
        style: GoogleFonts.inter(
          fontSize: 13.5,
          fontWeight: FontWeight.w600,
          color: const Color(0xFF0F172A),
        ),
        decoration: InputDecoration(
          border: InputBorder.none,
          isDense: true,
          contentPadding: EdgeInsets.zero,
          hintText: 'Subject Name',
          hintStyle: GoogleFonts.inter(
            fontSize: 13,
            color: const Color(0xFF94A3B8),
          ),
        ),
      ),
    );
  }

  Widget _buildDifficultyDropdown() {
    return Container(
      height: 44,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<SubjectDifficulty>(
          value: config.difficulty,
          isExpanded: true,
          icon: const Icon(
            Icons.keyboard_arrow_down_rounded,
            color: Color(0xFF64748B),
            size: 18,
          ),
          items: SubjectDifficulty.values.map((d) {
            return DropdownMenuItem<SubjectDifficulty>(
              value: d,
              child: Text(
                d.label,
                style: GoogleFonts.inter(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF0F172A),
                ),
              ),
            );
          }).toList(),
          onChanged: (val) {
            if (val != null) {
              onDifficultyChanged(val);
            }
          },
        ),
      ),
    );
  }

  Widget _buildPercentageField() {
    return Container(
      height: 44,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.centerLeft,
        children: [
          // Small floating label "Preparation" at the top border
          Positioned(
            top: -7,
            left: 2,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              color: Colors.white,
              child: Text(
                'Preparation',
                style: GoogleFonts.inter(
                  fontSize: 9,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF64748B),
                ),
              ),
            ),
          ),
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  initialValue: config.preparationPercentage.toString(),
                  keyboardType: TextInputType.number,
                  onChanged: (val) {
                    final num = int.tryParse(val) ?? 0;
                    onPercentageChanged(num.clamp(0, 100));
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
                '%',
                style: GoogleFonts.inter(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF64748B),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDeleteButton() {
    return IconButton(
      icon: const Icon(
        Icons.delete_outline_rounded,
        color: Color(0xFFEF4444), // red outline trash icon
        size: 20,
      ),
      splashRadius: 18,
      onPressed: onDelete,
    );
  }
}
