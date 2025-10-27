import 'package:bloc/bloc.dart';

/// Events for the HomeBloc.
abstract class HomeEvent {}

/// Event to load initial messages.
class LoadInitialMessages extends HomeEvent {}

/// States for the HomeBloc.
abstract class HomeState {}

/// Initial state.
class HomeInitial extends HomeState {}

/// Loading state.
class HomeLoading extends HomeState {}

/// Loaded state with messages.
class HomeLoaded extends HomeState {
  final List<String> messages;

  HomeLoaded(this.messages);
}

/// Error state.
class HomeError extends HomeState {
  final String message;

  HomeError(this.message);
}

/// BLoC for managing home screen state.
class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc() : super(HomeInitial()) {
    on<LoadInitialMessages>(_onLoadInitialMessages);
  }

  void _onLoadInitialMessages(
    LoadInitialMessages event,
    Emitter<HomeState> emit,
  ) async {
    emit(HomeLoading());
    try {
      // Simulate loading messages
      await Future.delayed(const Duration(seconds: 1));
      final messages = ['Welcome to Ethio Football!', 'Latest news loaded.'];
      emit(HomeLoaded(messages));
    } catch (e) {
      emit(HomeError('Failed to load messages'));
    }
  }

  /// Clear chat messages.
  void clearChatMessages() {
    // Implementation for clearing chat messages
  }
}
