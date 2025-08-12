import 'package:equatable/equatable.dart';

class TimerEvent extends Equatable{
  const TimerEvent();
  @override
  List<Object?> get props => [];

}

class StartEvent extends TimerEvent{
  final int duration;
  const StartEvent(this.duration);
  @override
  List<Object?> get props => [duration];
}

class RunEvent extends TimerEvent{
  final int duration;
  const RunEvent(this.duration);
  @override
  List<Object?> get props => [duration];

}

class PauseEvent extends TimerEvent{

}

class ResumeEvent extends TimerEvent{}

class ResetEvent extends TimerEvent{}