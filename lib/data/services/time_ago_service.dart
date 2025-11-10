import 'package:timeago/timeago.dart' as timeago;

class ShortMessages implements timeago.LookupMessages {
  @override
  String prefixAgo() => '';
  @override
  String prefixFromNow() => '';
  @override
  String suffixAgo() => '';
  @override
  String suffixFromNow() => '';
  @override
  String lessThanOneMinute(int seconds) => 'now';
  @override
  String aboutAMinute(int minutes) => '1m'; // minute
  @override
  String minutes(int minutes) => '${minutes}m'; // minutes
  @override
  String aboutAnHour(int minutes) => '1h'; // hour
  @override
  String hours(int hours) => '${hours}h'; // hours
  @override
  String aDay(int hours) => '1d'; // day
  @override
  String days(int days) => '${days}d'; // days
  @override
  String aboutAMonth(int days) => '1m'; // month
  @override
  String months(int months) => '${months}m'; // months
  @override
  String aboutAYear(int year) => '1y'; // year
  @override
  String years(int years) => '${years}y'; // years
  @override
  String wordSeparator() => '';
}
