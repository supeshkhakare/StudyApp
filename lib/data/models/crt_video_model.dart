import 'package:flutter/material.dart';

/// Category mapping model for CRT video items
class CrtVideoModel {
  final String id;
  final String title;
  final String channelName;
  final bool isVerifiedChannel;
  final String category; // 'Aptitude', 'Reasoning', 'Verbal', 'Programming', 'General Awareness'
  final String categoryTag; // E.g., 'Computer Fundamentals', 'Quantitative Aptitude'
  final Color categoryTagColor;
  final Color categoryTagBg;
  final String duration;
  final String views;
  final int viewsCount; // for numeric sorting
  final String uploadTime;
  final int uploadTimestamp; // for date/latest sorting
  final String thumbnail;
  final String? youtubeUrl;

  const CrtVideoModel({
    required this.id,
    required this.title,
    required this.channelName,
    this.isVerifiedChannel = true,
    required this.category,
    required this.categoryTag,
    required this.categoryTagColor,
    required this.categoryTagBg,
    required this.duration,
    required this.views,
    required this.viewsCount,
    required this.uploadTime,
    required this.uploadTimestamp,
    required this.thumbnail,
    this.youtubeUrl,
  });
}
