class Exam{

  final String name;
  final DateTime dateAndTime;
  final List<String> rooms;

  Exam({
    required this.name,
    required this.dateAndTime,
    required this.rooms
  });

  bool get isFinished => dateAndTime.isBefore(DateTime.now());

  String get date => '${dateAndTime.day}/${dateAndTime.month}/${dateAndTime.year}';

  String get time{
    final minutes = dateAndTime.minute.toString().padLeft(2, '0');
    return '${dateAndTime.hour}:$minutes';
  }

  String get timeLeft{
    final timeLeft  = dateAndTime.difference(DateTime.now());
    return '${timeLeft.inDays} дена, ${timeLeft.inHours % 24} часа';
  }
}