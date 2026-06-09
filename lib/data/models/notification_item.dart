import 'package:equatable/equatable.dart';

/// A notification shown in the profile / notifications area.
class NotificationItem extends Equatable {
  const NotificationItem({
    required this.id,
    required this.title,
    required this.body,
    required this.time,
    this.read = false,
  });

  final String id;
  final String title;
  final String body;
  final String time;
  final bool read;

  NotificationItem copyWith({bool? read}) => NotificationItem(
        id: id,
        title: title,
        body: body,
        time: time,
        read: read ?? this.read,
      );

  @override
  List<Object?> get props => [id, read];
}
