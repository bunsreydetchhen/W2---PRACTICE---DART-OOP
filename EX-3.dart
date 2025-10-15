class MyDuration {
  int _milliseconds = 0;

  MyDuration.fromHours(int hours) : _milliseconds = hours * 3600000;
  MyDuration.fromMinutes(int minutes) : _milliseconds = minutes * 60000;
  MyDuration.fromSeconds(int seconds) : _milliseconds = seconds * 1000;

  // Private constructor to create a duration from milliseconds
  MyDuration._(int milliseconds) : _milliseconds = milliseconds;

  // Display the duration in a readable format
  @override
  String toString() {
    int totalSeconds = _milliseconds ~/ 1000;
    int seconds = totalSeconds % 60;
    int totalMinutes = totalSeconds ~/ 60;
    int minutes = totalMinutes % 60;
    int hours = totalMinutes ~/ 60;
    return '$hours hours, $minutes minutes, $seconds seconds';
  }

  // Addition
  MyDuration operator +(MyDuration other) => MyDuration._(_milliseconds + other._milliseconds);

  // Subtraction - throws when result would be negative
  MyDuration operator -(MyDuration other) {
    if (_milliseconds >= other._milliseconds) {
      return MyDuration._(_milliseconds - other._milliseconds);
    }
    throw Exception('Resulting duration would be negative');
  }

  // Relational operators
  bool operator >(MyDuration other) => _milliseconds > other._milliseconds;
  bool operator <(MyDuration other) => _milliseconds < other._milliseconds;
  bool operator >=(MyDuration other) => _milliseconds >= other._milliseconds;
  bool operator <=(MyDuration other) => _milliseconds <= other._milliseconds;
}

void main() {
  MyDuration duration1 = MyDuration.fromHours(3); // 3 hours
  MyDuration duration2 = MyDuration.fromMinutes(45); // 45 minutes

  print('duration1: $duration1');
  print('duration2: $duration2');

  // Show addition
  print('Sum: ${duration1 + duration2}'); // 3 hours, 45 minutes, 0 seconds

  // Comparison
  print('duration1 > duration2: ${duration1 > duration2}'); // true

  // Subtraction that will throw (45 minutes - 3 hours)
  try {
    print('duration2 - duration1: ${duration2 - duration1}');
  } catch (e) {
    print('Caught error: $e');
  }

  // Subtraction the other way (3 hours - 45 minutes)
  print('duration1 - duration2: ${duration1 - duration2}');
}
