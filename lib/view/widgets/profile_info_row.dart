import 'package:flutter/material.dart';

class ProfileInfoRow extends StatelessWidget {
  final String title;
  final String value;
  final Widget? valuePrefix;

  const ProfileInfoRow({
    Key? key,
    required this.title,
    required this.value,
    this.valuePrefix,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title.toUpperCase(),
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.2,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              if (valuePrefix != null) ...[
                valuePrefix!,
                const SizedBox(width: 6),
              ],
              Expanded(
                child: Text(
                  value,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.black87,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
