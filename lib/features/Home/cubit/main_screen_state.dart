import 'package:equatable/equatable.dart';

class MainScreenState extends Equatable {
  final int selectedTab;

  const MainScreenState({this.selectedTab = 0});

  MainScreenState copyWith({int? selectedTab}) {
    return MainScreenState(
      selectedTab: selectedTab ?? this.selectedTab,
    );
  }

  @override
  List<Object?> get props => [selectedTab];
}
