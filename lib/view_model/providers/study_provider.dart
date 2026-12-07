import 'package:flutter/material.dart';
import '../../data/models/subject_model.dart';
import '../../data/models/video_model.dart';
import '../../data/repositories/study_repository.dart';
import '../../core/services/download_service.dart';

class StudyProvider extends ChangeNotifier {
  final StudyRepository _repository;
  final DownloadService _downloadService = DownloadService();

  StudyProvider(this._repository);

  List<SubjectModel> _subjects = [];
  List<VideoModel> _recommendedVideos = [];
  bool _isLoading = false;
  String? _errorMessage;

  // PDF Download State
  final Map<int, double> _downloadProgress = {};
  final Map<int, bool> _isDownloading = {};

  List<SubjectModel> get subjects => _subjects;
  List<VideoModel> get recommendedVideos => _recommendedVideos;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  // Getters for download state
  double getDownloadProgress(int subjectId) => _downloadProgress[subjectId] ?? 0.0;
  bool isSubjectDownloading(int subjectId) => _isDownloading[subjectId] ?? false;

  Future<void> initializeData(int semester) async {
    print('[DEBUG] Initializing study data for Semester: $semester');
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // 1. Fetch Subjects
      _subjects = await _repository.getSubjects(semester);
      print('[DEBUG] Subjects fetched: ${_subjects.length}');
      
      // 2. Fetch Videos for these subjects
      if (_subjects.isNotEmpty) {
        final subjectIds = _subjects.map((s) => s.id).toList();
        print('[DEBUG] Querying videos for Subject IDs: $subjectIds');
        final allVideos = await _repository.getRecommendedVideos(subjectIds);
        print('[DEBUG] Total videos fetched from DB: ${allVideos.length}');
        
        // 3. Filter: Exactly one video per subject for recommendations
        final Map<int, VideoModel> uniqueVideos = {};
        for (var video in allVideos) {
          if (!uniqueVideos.containsKey(video.subjectId)) {
            uniqueVideos[video.subjectId] = video;
          }
        }
        _recommendedVideos = uniqueVideos.values.toList();
        print('[DEBUG] Recommended videos (filtered): ${_recommendedVideos.length}');
      } else {
        _recommendedVideos = [];
        print('[DEBUG] No subjects found, skipped video fetch.');
      }
      _errorMessage = null;
    } catch (e) {
      _errorMessage = 'Failed to load study data. Please try again.';
      print('[DEBUG] Error initializing study data: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> downloadPdf(SubjectModel subject) async {
    if (subject.pdfUrl == null || subject.pdfUrl!.isEmpty) {
      print('[DEBUG] No PDF URL for subject: ${subject.name}');
      return;
    }

    final subjectId = subject.id;
    
    // If already downloading, ignore
    if (_isDownloading[subjectId] == true) return;

    _isDownloading[subjectId] = true;
    _downloadProgress[subjectId] = 0.0;
    notifyListeners();

    try {
      final fileName = '${subject.name.replaceAll(' ', '_')}.pdf';
      final filePath = await _downloadService.downloadFile(
        url: subject.pdfUrl!,
        fileName: fileName,
        onProgress: (progress) {
          _downloadProgress[subjectId] = progress;
          notifyListeners();
        },
      );

      if (filePath != null) {
        print('[DEBUG] Downloaded PDF to: $filePath');
        await _downloadService.openFile(filePath);
      } else {
        print('[DEBUG] Failed to download PDF for ${subject.name}');
      }
    } catch (e) {
      print('[DEBUG] Error downloading PDF: $e');
    } finally {
      _isDownloading[subjectId] = false;
      _downloadProgress[subjectId] = 0.0;
      notifyListeners();
    }
  }

  void clear() {
    _subjects = [];
    _recommendedVideos = [];
    _isLoading = false;
    notifyListeners();
  }
}
