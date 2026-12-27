import '../entities/activity_entity.dart';

abstract class HomeRepository {
  //contract method to fetch home screen activities
  Future<List<ActivityEntity>> getRecentActivities();
}