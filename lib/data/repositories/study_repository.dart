import '../data_sources/study_remote_data_source.dart';
import '../models/subject_model.dart';
import '../models/video_model.dart';
import '../models/user_model.dart';

class StudyRepository {
  final StudyRemoteDataSource _remoteDataSource;

  StudyRepository(this._remoteDataSource);

  Future<List<SubjectModel>> getSubjects(int semester) async {
    return await _remoteDataSource.getSubjectsBySemester(semester);
  }

  Future<List<VideoModel>> getRecommendedVideos(List<int> subjectIds) async {
    return await _remoteDataSource.getVideosForSubjects(subjectIds);
  }

  Future<void> saveUser(UserModel user) async {
    await _remoteDataSource.upsertUser(user.toJson());
  }

  Future<UserModel?> getUser(String userId) async {
    final data = await _remoteDataSource.getUser(userId);
    if (data != null) {
      return UserModel.fromJson(data);
    }
    return null;
  }
}
