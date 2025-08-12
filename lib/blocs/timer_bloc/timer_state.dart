import 'package:equatable/equatable.dart';


class TimerState extends Equatable{
  final int duration;
  const TimerState(this.duration);
  @override
  List<Object?> get props => [duration];
}

class InitialState extends TimerState{
  InitialState(int duration) : super(duration);
}

class RunningState extends TimerState{
  RunningState(int duration) : super(duration);
}

class PausedState extends TimerState{
  PausedState(int duration) : super(duration);
}

class CompletedState extends TimerState{
  CompletedState() : super(0);
}