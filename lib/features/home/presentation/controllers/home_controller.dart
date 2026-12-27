import 'package:flutter/material.dart';
import '../../domain/entities/activity_entity.dart';
import '../../domain/repositories/home_repository.dart';

class HomeController extends ChangeNotifier {
  final HomeRepository homeRepository;

  HomeController({required this.homeRepository});

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  List<ActivityEntity> _activities = [];
  List<ActivityEntity> get activities => _activities;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  //fetces the acivities and broadcast the update to ui
  Future<void> fetchActivities() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try{
      _activities = await homeRepository.getRecentActivities();
    }
    catch(e){
      _errorMessage = "Failed to load activities, please try again later";
    }
    finally{
      _isLoading = false;
      notifyListeners();
    }
  }

}