import 'dart:async';

import 'package:bloc_event_state/blocs/timer_bloc/timer_event.dart';
import 'package:bloc_event_state/blocs/timer_bloc/timer_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TimerBloc extends Bloc<TimerEvent, TimerState> {
  static const int _initDuration = 60;
  StreamSubscription<int>? _timerSubscription;

  TimerBloc() : super(InitialState(_initDuration)) {
    // Bắt đầu timer
    on<StartEvent>((event, emit) {
      emit(RunningState(event.duration));
      _timerSubscription?.cancel();
      _timerSubscription = tick(event.duration).listen((duration) {
        add(RunEvent(duration));
      });
    });

    // Tick mỗi giây
    on<RunEvent>((event, emit) {
      emit(event.duration > 0
          ? RunningState(event.duration)
          : CompletedState());
    });

    // Tạm dừng
    on<PauseEvent>((event, emit) {
      if (state is RunningState) {
        _timerSubscription?.pause();
        emit(PausedState(state.duration));
      }
    });

    // Tiếp tục
    on<ResumeEvent>((event, emit) {
      if (state is PausedState) {
        _timerSubscription?.resume();
        emit(RunningState(state.duration));
      }
    });

    // Reset về ban đầu
    on<ResetEvent>((event, emit) {
      _timerSubscription?.cancel();
      emit(InitialState(_initDuration));
    });
  }

  @override
  Future<void> close() {
    _timerSubscription?.cancel();
    return super.close();
  }

  // Tạo stream đếm ngược
  Stream<int> tick(int ticks) {
    return Stream.periodic(const Duration(seconds: 1), (x) => ticks - x - 1)
        .take(ticks);
  }
}













/*
class TimerBloc extends Bloc<TimerEvent, TimerState>{
  static int _initDuration = 60;

  TimerBloc() : super(InitialState(_initDuration));

  StreamSubscription<int>? _timerSubscription;

  @override
  Stream<TimerState> mapEventToState(TimerEvent event) async*{
    if(event is StartEvent){
      yield RunningState(event.duration);
      _timerSubscription?.cancel();
      _timerSubscription = tick(event.duration).listen((duration) => add(RunEvent(duration)));
    }

    else if(event is RunEvent){
      yield event.duration > 0 ? RunningState(event.duration) : CompletedState();
    }

    else if(event is PauseEvent){
      if(state is RunningState){
        _timerSubscription?.pause();
        yield PausedState(state.duration);
      }
    }

    else if(event is ResumeEvent){
      if(state is PausedState){
        _timerSubscription?.resume();
        yield RunningState(state.duration);
      }
    }

    else if(event is ResetEvent){
      _timerSubscription?.cancel();
      yield InitialState(_initDuration);

    }

  }


  @override
  Future<void> close() {
    // TODO: implement close
    _timerSubscription?.cancel();
    return super.close();
  }

  Stream<int> tick(int ticks){
    return Stream.periodic(const Duration(seconds: 1), (x) => ticks - x - 1).take(ticks);
  }


}

 */