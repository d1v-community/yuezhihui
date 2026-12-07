import 'package:flutter/foundation.dart';

import '../utils/date_utils.dart';

/// Offline demo data used only to capture App Store screenshots.
///
/// Enabled by building a debug app with `--dart-define=SCREENSHOT_DEMO=true`.
/// Release builds never enable it: the flag is also gated on [kDebugMode].
/// The start route is chosen with `--dart-define=DEMO_ROUTE=/analysis`.
class DemoApi {
  static const _flag = bool.fromEnvironment('SCREENSHOT_DEMO');

  static bool get enabled => kDebugMode && _flag;

  static const _route = String.fromEnvironment('DEMO_ROUTE');

  /// The route to open first, from `--dart-define=DEMO_ROUTE=/analysis`.
  static String? get initialRoute =>
      enabled && _route.isNotEmpty ? _route : null;

  /// Days ago that each recorded period started (newest first). The newest
  /// one is ongoing so the home screen shows today as a recorded day.
  static const _startsAgo = [2, 30, 58, 87, 115, 144, 172];
  static const _volumes = [
    [9.0, 26.0, 30.0, 18.0, 8.0, 3.0],
    [11.0, 29.0, 27.0, 15.0, 6.0],
    [8.0, 24.0, 30.0, 17.0, 7.0, 2.0],
    [10.0, 28.0, 25.0, 14.0, 5.0],
    [12.0, 33.0, 36.0, 21.0, 9.0, 4.0],
    [9.0, 25.0, 28.0, 16.0, 6.0],
    [10.0, 27.0, 29.0, 15.0, 6.0, 2.0],
  ];
  static const _colorsByDay = ['pink', 'red', 'dark', 'red', 'rust', 'brown'];

  static Map<String, dynamic> respond(
    String method,
    String path, {
    Map<String, String>? query,
  }) {
    if (method != 'GET') return {'success': true};
    if (path == '/api/auth/me') {
      return {
        'authenticated': true,
        'user': {
          'id': 'demo',
          'email': 'hello@yuezhihui.xyz',
          'displayName': 'Lin',
          'useTampon': true,
        },
      };
    }
    if (path == '/api/onboarding/v2/state') {
      return {
        'session': {'status': 'completed'},
        'answers': <String, dynamic>{},
      };
    }
    if (path == '/api/menstrual/daily') {
      return {'success': true, 'data': _range(query)};
    }
    if (path.startsWith('/api/menstrual/daily/')) {
      return {'success': true, 'data': _day(path.split('/').last)};
    }
    if (path == '/api/analysis/overview') {
      return {'success': true, 'data': _overview()};
    }
    if (path == '/api/analysis/cycles') {
      final cycles = List.generate(_startsAgo.length - 1, (i) => _cycle(i + 1));
      return {
        'success': true,
        'data': {
          'page': 1,
          'pageSize': cycles.length,
          'total': cycles.length,
          'list': cycles,
        },
      };
    }
    if (path.startsWith('/api/analysis/cycles/')) {
      final id = int.tryParse(path.split('/').last) ?? 101;
      return {'success': true, 'data': _cycleDetail(id - 100)};
    }
    return {'success': true, 'data': <String, dynamic>{}};
  }

  static String _start(int index) => addDaysYmd(todayYmd(), -_startsAgo[index]);

  /// Returns (cycle index, day index) when [date] falls in a period.
  static (int, int)? _locate(String date) {
    for (var i = 0; i < _startsAgo.length; i++) {
      final start = _start(i);
      for (var d = 0; d < _volumes[i].length; d++) {
        if (addDaysYmd(start, d) == date) return (i, d);
      }
    }
    return null;
  }

  static double _dayVolume(String date) {
    final hit = _locate(date);
    if (hit == null) return 0;
    if (hit.$1 == 0 &&
        addDaysYmd(_start(0), hit.$2).compareTo(todayYmd()) > 0) {
      return 0;
    }
    return _volumes[hit.$1][hit.$2];
  }

  static List<Map<String, dynamic>> _range(Map<String, String>? query) {
    final start = query?['start'] ?? addDaysYmd(todayYmd(), -14);
    final end = query?['end'] ?? todayYmd();
    final out = <Map<String, dynamic>>[];
    for (var d = start; d.compareTo(end) <= 0; d = addDaysYmd(d, 1)) {
      final volume = _dayVolume(d);
      if (volume <= 0) continue;
      final hit = _locate(d)!;
      out.add({
        'date': d,
        'hasBleeding': true,
        'totalVolumeMl': volume,
        'dayColor': _colorsByDay[hit.$2],
      });
    }
    return out;
  }

  static Map<String, dynamic> _day(String date) {
    final volume = _dayVolume(date);
    if (volume <= 0) {
      return {
        'date': date,
        'hasBleeding': false,
        'totalVolumeMl': 0,
        'dayColor': null,
        'clotCounts': {'small': 0, 'large': 0},
        'events': <Map<String, dynamic>>[],
      };
    }
    final hit = _locate(date)!;
    final color = _colorsByDay[hit.$2];
    final events = <Map<String, dynamic>>[
      _event(
        1,
        date,
        '07:40',
        'pad',
        productType: 'night',
        volume: 9,
        color: color,
      ),
      _event(
        2,
        date,
        '11:15',
        'tampon',
        model: 'regular',
        volume: 7,
        color: color,
      ),
      _event(
        3,
        date,
        '15:30',
        'pad',
        productType: 'day',
        volume: 8,
        color: color,
      ),
      _event(4, date, '15:30', 'symptom', symptom: '小血块'),
      _event(
        5,
        date,
        '19:20',
        'pad',
        productType: 'day',
        volume: 6,
        color: color,
      ),
    ];
    return {
      'date': date,
      'hasBleeding': true,
      'totalVolumeMl': volume,
      'dayColor': color,
      'clotCounts': {'small': 1, 'large': 0},
      'events': events,
    };
  }

  static Map<String, dynamic> _event(
    int id,
    String date,
    String time,
    String type, {
    String? productType,
    String? model,
    String? color,
    double? volume,
    String? symptom,
  }) {
    return {
      'id': id,
      'eventTime': '${date}T$time:00',
      'eventType': type,
      'productType': ?productType,
      'model': ?model,
      'color': ?color,
      'volumeMl': ?volume,
      'symptomName': ?symptom,
    };
  }

  static double _total(int index) =>
      _volumes[index].fold<double>(0, (sum, v) => sum + v);

  static Map<String, dynamic> _overview() {
    final timeline = <Map<String, dynamic>>[];
    for (var i = 1; i < _startsAgo.length; i++) {
      final start = _start(i);
      timeline.add({
        'cycleStart': start,
        'startLabel': start.substring(5).replaceAll('-', '/'),
        'menstrualDays': _volumes[i].length,
        'intervalDays': _startsAgo[i] - _startsAgo[i - 1],
        'totalVolumeMl': _total(i),
      });
    }
    return {
      'cycleCount': _startsAgo.length - 1,
      'healthScore': 86,
      'trend': {'status': '平稳'},
      'regularity': {'status': '规律', 'link': ''},
      'cycleTimeline': timeline,
      'risks': <Map<String, dynamic>>[],
    };
  }

  static Map<String, dynamic> _cycle(int index) {
    final start = _start(index);
    final total = _total(index);
    return {
      'cycleId': 100 + index,
      'startDate': start,
      'endDate': addDaysYmd(start, _volumes[index].length - 1),
      'daysCount': _volumes[index].length,
      'totalVolumeMl': total,
      'level': {'status': total > 95 ? '正常，略多水平' : '正常，平均水平', 'link': ''},
      'distribution': {'status': '正常', 'link': ''},
      'color': {'status': '正常', 'link': ''},
      'clot': {'status': '正常', 'link': ''},
    };
  }

  static Map<String, dynamic> _cycleDetail(int index) {
    final safe = index.clamp(1, _startsAgo.length - 1);
    final start = _start(safe);
    final days = <Map<String, dynamic>>[];
    for (var d = 0; d < _volumes[safe].length; d++) {
      days.add({
        'dayIndex': d + 1,
        'date': addDaysYmd(start, d),
        'totalVolumeMl': _volumes[safe][d],
        'dayColor': _colorsByDay[d],
        'clotLevel': d == 2 ? '小血块' : '无',
        'symptoms': <String>[],
        'products': List.filled(d < 3 ? 4 : 2, <String, dynamic>{}),
      });
    }
    return {
      'cycle': _cycle(safe),
      'days': days,
      'products': {
        'settlement': {'stats': <Map<String, dynamic>>[]},
      },
    };
  }
}
