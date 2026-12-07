import 'package:flutter/material.dart';

class OptionTile extends StatelessWidget {
  final String label;
  final String text;
  final bool isSelected;
  final bool isCorrect;
  final bool isWrong;
  final VoidCallback onTap;

  const OptionTile({
    Key? key,
    required this.label,
    required this.text,
    required this.isSelected,
    this.isCorrect = false,
    this.isWrong = false,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Color getBorderColor() {
      if (isCorrect) return Colors.green.shade600;
      if (isWrong) return Colors.red.shade600;
      if (isSelected) return const Color(0xFF635BFF);
      return Colors.grey.shade300;
    }

    Color getRadioColor() {
      if (isCorrect) return Colors.green.shade600;
      if (isWrong) return Colors.red.shade600;
      return const Color(0xFF635BFF);
    }

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: isCorrect 
              ? Colors.green.shade50 
              : isWrong 
                  ? Colors.red.shade50 
                  : Colors.white.withOpacity(0.9),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: getBorderColor(),
            width: (isCorrect || isWrong || isSelected) ? 2 : 1,
          ),
          boxShadow: [
            if (!isCorrect && !isWrong)
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
          ],
        ),
        child: Row(
          children: [
            // Custom Radio Button / Icon
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: getBorderColor(),
                  width: 2,
                ),
              ),
              child: (isSelected || isCorrect || isWrong)
                  ? Center(
                      child: isCorrect
                          ? Icon(Icons.check, size: 16, color: Colors.green.shade600)
                          : isWrong
                              ? Icon(Icons.close, size: 16, color: Colors.red.shade600)
                              : Container(
                                  width: 12,
                                  height: 12,
                                  decoration: BoxDecoration(
                                    color: getRadioColor(),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                    )
                  : Center(
                      child: Text(
                        label,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey.shade500,
                        ),
                      ),
                    ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                text,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: (isCorrect || isWrong || isSelected) ? FontWeight.w700 : FontWeight.w500,
                  color: (isCorrect || isWrong) ? Colors.black87 : Colors.black87,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
