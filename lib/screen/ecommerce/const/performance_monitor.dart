import 'dart:developer' as dev;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class PerformanceMonitor {
  static final PerformanceMonitor _instance = PerformanceMonitor._internal();
  factory PerformanceMonitor() => _instance;
  PerformanceMonitor._internal();

  final Map<String, DateTime> _startTimes = {};
  final Map<String, List<Duration>> _measurements = {};

  void startTimer(String operation) {
    _startTimes[operation] = DateTime.now();
    if (kDebugMode) {
      dev.log('Performance: Started timing $operation');
    }
  }

  void endTimer(String operation) {
    final startTime = _startTimes[operation];
    if (startTime != null) {
      final duration = DateTime.now().difference(startTime);
      _measurements.putIfAbsent(operation, () => []).add(duration);

      if (kDebugMode) {
        dev.log('Performance: $operation took ${duration.inMilliseconds}ms');
      }

      _startTimes.remove(operation);
    }
  }

  Duration? getAverageTime(String operation) {
    final measurements = _measurements[operation];
    if (measurements == null || measurements.isEmpty) return null;

    final totalMs = measurements.fold<int>(
      0,
      (sum, duration) => sum + duration.inMilliseconds,
    );
    return Duration(milliseconds: totalMs ~/ measurements.length);
  }

  void logPerformanceSummary() {
    if (kDebugMode) {
      dev.log('=== Performance Summary ===');
      _measurements.forEach((operation, measurements) {
        final avgTime = getAverageTime(operation);
        dev.log(
          '$operation: ${measurements.length} calls, avg: ${avgTime?.inMilliseconds}ms',
        );
      });
    }
  }

  void clearMeasurements() {
    _measurements.clear();
    _startTimes.clear();
  }
}

// Widget performance wrapper
class PerformanceWrapper extends StatefulWidget {
  final Widget child;
  final String operationName;

  const PerformanceWrapper({
    super.key,
    required this.child,
    required this.operationName,
  });

  @override
  State<PerformanceWrapper> createState() => _PerformanceWrapperState();
}

class _PerformanceWrapperState extends State<PerformanceWrapper> {
  @override
  void initState() {
    super.initState();
    PerformanceMonitor().startTimer(widget.operationName);
  }

  @override
  void dispose() {
    PerformanceMonitor().endTimer(widget.operationName);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}

// Memory usage monitor
class MemoryMonitor {
  static void logMemoryUsage(String context) {
    if (kDebugMode) {
      // This is a simplified memory monitoring
      // In a real app, you might want to use more sophisticated memory profiling
      dev.log('Memory: $context - Current memory usage logged');
    }
  }
}

// Network performance monitor
class NetworkPerformanceMonitor {
  static final Map<String, DateTime> _requestStartTimes = {};

  static void startRequest(String requestId) {
    _requestStartTimes[requestId] = DateTime.now();
    if (kDebugMode) {
      dev.log('Network: Started request $requestId');
    }
  }

  static void endRequest(String requestId, {bool success = true}) {
    final startTime = _requestStartTimes[requestId];
    if (startTime != null) {
      final duration = DateTime.now().difference(startTime);
      if (kDebugMode) {
        dev.log(
          'Network: Request $requestId ${success ? 'completed' : 'failed'} in ${duration.inMilliseconds}ms',
        );
      }
      _requestStartTimes.remove(requestId);
    }
  }
}
