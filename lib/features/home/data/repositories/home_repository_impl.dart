import '../../domain/entities/activity_entity.dart';
import '../../domain/repositories/home_repository.dart';

class HomeRepositoryImpl implements HomeRepository{
  @override
  Future<List<ActivityEntity>> getRecentActivities() async {
    //simulate API network latency
    await Future.delayed(const Duration(seconds: 1));

    //return mock data
    return[
      const ActivityEntity(
        id: '1',
        title: 'Security Alert.',
        description: 'New login detected from a chrome browser on windows.',
        timestamp: '2 mins ago.',
      ),

      const ActivityEntity(
        id: '2',
        title: 'Profile Updated.',
        description: 'You successfully changed your display name.',
        timestamp: '1 hour ago.',
      ),

      const ActivityEntity(
        id: '3',
        title: 'System Update.',
        description: 'App version v2.0.0 has been successfully installed.',
        timestamp: 'Yesterday',
      ),

           
    ];
  } 
}