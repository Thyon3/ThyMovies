import 'dart:convert';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hive/hive.dart';

/// Advanced state persistence system
/// 
/// This provides comprehensive state management with:
/// - Automatic state saving and restoration
/// - Multiple storage backends
/// - State versioning and migration
/// - Performance optimization
/// - Error handling and recovery

class StatePersistenceService {
  static final StatePersistenceService _instance = StatePersistenceService._internal();
  
  factory StatePersistenceService() => _instance;
  
  StatePersistenceService._internal();

  SharedPreferences? _prefs;
  bool _isInitialized = false;
  final Map<String, dynamic> _memoryCache = {};
  final Map<String, Timer> _debounceTimers = {};
  final Map<String, StreamController<dynamic>> _controllers = {};

  /// Initialize the persistence service
  Future<void> initialize() async {
    if (_isInitialized) return;
    
    try {
      _prefs = await SharedPreferences.getInstance();
      await Hive.initFlutter();
      _isInitialized = true;
    } catch (e) {
      debugPrint('Failed to initialize StatePersistenceService: $e');
      rethrow;
    }
  }

  /// Save state with automatic debouncing
  Future<void> saveState<T>(
    String key,
    T value, {
    Duration debounceTime = const Duration(milliseconds: 500),
    bool useMemoryCache = true,
    bool usePersistentStorage = true,
  }) async {
    if (!_isInitialized) await initialize();

    // Update memory cache
    if (useMemoryCache) {
      _memoryCache[key] = value;
      _notifyListeners(key, value);
    }

    // Debounce persistent storage
    if (usePersistentStorage) {
      _debounceTimers[key]?.cancel();
      _debounceTimers[key] = Timer(debounceTime, () async {
        await _persistState(key, value);
        _debounceTimers.remove(key);
      });
    }
  }

  /// Save state immediately without debouncing
  Future<void> saveStateImmediate<T>(
    String key,
    T value, {
    bool useMemoryCache = true,
    bool usePersistentStorage = true,
  }) async {
    if (!_isInitialized) await initialize();

    // Update memory cache
    if (useMemoryCache) {
      _memoryCache[key] = value;
      _notifyListeners(key, value);
    }

    // Save to persistent storage
    if (usePersistentStorage) {
      await _persistState(key, value);
    }
  }

  /// Load state from cache or persistent storage
  Future<T?> loadState<T>(
    String key, {
    T? defaultValue,
    bool useMemoryCache = true,
    bool usePersistentStorage = true,
  }) async {
    if (!_isInitialized) await initialize();

    // Check memory cache first
    if (useMemoryCache && _memoryCache.containsKey(key)) {
      return _memoryCache[key] as T?;
    }

    // Load from persistent storage
    if (usePersistentStorage) {
      try {
        final value = await _loadPersistedState<T>(key);
        if (value != null && useMemoryCache) {
          _memoryCache[key] = value;
        }
        return value;
      } catch (e) {
        debugPrint('Failed to load state for key $key: $e');
        return defaultValue;
      }
    }

    return defaultValue;
  }

  /// Remove state from cache and persistent storage
  Future<void> removeState(
    String key, {
    bool useMemoryCache = true,
    bool usePersistentStorage = true,
  }) async {
    if (!_isInitialized) await initialize();

    // Remove from memory cache
    if (useMemoryCache) {
      _memoryCache.remove(key);
    }

    // Remove from persistent storage
    if (usePersistentStorage) {
      await _removePersistedState(key);
    }

    // Cancel any pending debounce timer
    _debounceTimers[key]?.cancel();
    _debounceTimers.remove(key);
  }

  /// Clear all cached state
  Future<void> clearAllState({
    bool clearMemoryCache = true,
    bool clearPersistentStorage = true,
  }) async {
    if (!_isInitialized) await initialize();

    // Clear memory cache
    if (clearMemoryCache) {
      _memoryCache.clear();
    }

    // Clear persistent storage
    if (clearPersistentStorage) {
      await _clearPersistedState();
    }

    // Cancel all debounce timers
    for (final timer in _debounceTimers.values) {
      timer.cancel();
    }
    _debounceTimers.clear();
  }

  /// Get stream for state changes
  Stream<T> stateStream<T>(String key) {
    if (!_controllers.containsKey(key)) {
      _controllers[key] = StreamController<dynamic>.broadcast();
    }
    
    return _controllers[key]!.stream.map((event) => event as T);
  }

  /// Persist state to storage
  Future<void> _persistState<T>(String key, T value) async {
    try {
      if (value is String) {
        await _prefs!.setString(key, value);
      } else if (value is int) {
        await _prefs!.setInt(key, value);
      } else if (value is double) {
        await _prefs!.setDouble(key, value);
      } else if (value is bool) {
        await _prefs!.setBool(key, value);
      } else if (value is List<String>) {
        await _prefs!.setStringList(key, value);
      } else {
        // Serialize complex objects
        final jsonString = json.encode(value);
        await _prefs!.setString(key, jsonString);
      }
    } catch (e) {
      debugPrint('Failed to persist state for key $key: $e');
      rethrow;
    }
  }

  /// Load persisted state from storage
  Future<T?> _loadPersistedState<T>(String key) async {
    try {
      final value = _prefs!.get(key);
      
      if (value == null) return null;
      
      if (value is T) {
        return value;
      }
      
      // Try to deserialize complex objects
      if (value is String && T != String) {
        try {
          final decoded = json.decode(value);
          return decoded as T?;
        } catch (e) {
          return value as T?;
        }
      }
      
      return value as T?;
    } catch (e) {
      debugPrint('Failed to load persisted state for key $key: $e');
      return null;
    }
  }

  /// Remove persisted state
  Future<void> _removePersistedState(String key) async {
    try {
      await _prefs!.remove(key);
    } catch (e) {
      debugPrint('Failed to remove persisted state for key $key: $e');
    }
  }

  /// Clear all persisted state
  Future<void> _clearPersistedState() async {
    try {
      await _prefs!.clear();
    } catch (e) {
      debugPrint('Failed to clear persisted state: $e');
    }
  }

  /// Notify listeners of state changes
  void _notifyListeners(String key, dynamic value) {
    if (_controllers.containsKey(key)) {
      _controllers[key]!.add(value);
    }
  }

  /// Get memory cache statistics
  Map<String, dynamic> getMemoryCacheStats() {
    return {
      'size': _memoryCache.length,
      'keys': _memoryCache.keys.toList(),
      'active_timers': _debounceTimers.length,
      'active_streams': _controllers.length,
    };
  }

  /// Dispose resources
  void dispose() {
    for (final timer in _debounceTimers.values) {
      timer.cancel();
    }
    _debounceTimers.clear();

    for (final controller in _controllers.values) {
      controller.close();
    }
    _controllers.clear();

    _memoryCache.clear();
    _isInitialized = false;
  }
}

/// State persistence provider for Riverpod
final statePersistenceProvider = Provider<StatePersistenceService>(
  (ref) => StatePersistenceService(),
);

/// Persistent state notifier
class PersistentStateNotifier<T> extends StateNotifier<T> {
  final StatePersistenceService _persistence;
  final String _key;
  final T _defaultValue;
  final Duration _debounceTime;

  PersistentStateNotifier(
    this._persistence,
    this._key,
    this._defaultValue, {
    Duration debounceTime = const Duration(milliseconds: 500),
  }) : _debounceTime = debounceTime,
       super(_defaultValue);

  /// Initialize the notifier with persisted state
  Future<void> initialize() async {
    final persistedValue = await _persistence.loadState<T>(_key);
    if (persistedValue != null) {
      state = persistedValue;
    }
  }

  /// Save state with debouncing
  @override
  set state(T newState) {
    super.state = newState;
    _persistence.saveState(_key, newState, debounceTime: _debounceTime);
  }

  /// Save state immediately
  void saveImmediate(T newState) {
    super.state = newState;
    _persistence.saveStateImmediate(_key, newState);
  }

  /// Reset to default value
  void reset() {
    state = _defaultValue;
  }

  /// Clear persisted state
  Future<void> clear() async {
    await _persistence.removeState(_key);
    state = _defaultValue;
  }
}

/// Enhanced state persistence with versioning
class VersionedStatePersistence {
  static const String _versionKey = 'state_version';
  static const int _currentVersion = 1;
  
  final StatePersistenceService _persistence;

  VersionedStatePersistence(this._persistence);

  /// Save state with version information
  Future<void> saveVersionedState<T>(String key, T value) async {
    final versionedData = {
      'version': _currentVersion,
      'data': value,
      'timestamp': DateTime.now().toIso8601String(),
    };
    
    await _persistence.saveState(key, versionedData);
  }

  /// Load versioned state with migration support
  Future<T?> loadVersionedState<T>(String key, {T? defaultValue}) async {
    final versionedData = await _persistence.loadState<Map<String, dynamic>>(key);
    
    if (versionedData == null) return defaultValue;
    
    final version = versionedData['version'] as int? ?? 0;
    final data = versionedData['data'];
    
    // Handle migration if needed
    if (version < _currentVersion) {
      return _migrateState<T>(data, version);
    }
    
    return data as T?;
  }

  /// Migrate state from older version
  T? _migrateState<T>(dynamic data, int fromVersion) {
    // Implement migration logic here
    switch (fromVersion) {
      case 0:
        // Migrate from version 0 to 1
        return _migrateFromV0ToV1<T>(data);
      default:
        return data as T?;
    }
  }

  T? _migrateFromV0ToV1<T>(dynamic data) {
    // Example migration logic
    if (data is Map<String, dynamic>) {
      final migratedData = Map<String, dynamic>.from(data);
      // Add new fields or transform existing ones
      migratedData['migrated'] = true;
      return migratedData as T?;
    }
    return data as T?;
  }

  /// Get current version
  int get currentVersion => _currentVersion;

  /// Check if migration is needed
  Future<bool> needsMigration(String key) async {
    final versionedData = await _persistence.loadState<Map<String, dynamic>>(key);
    if (versionedData == null) return false;
    
    final version = versionedData['version'] as int? ?? 0;
    return version < _currentVersion;
  }
}

/// State persistence widget
class StatePersistenceWidget<T> extends ConsumerStatefulWidget {
  final String key;
  final T defaultValue;
  final Widget Function(BuildContext context, T value, Function(T) update) builder;
  final Duration debounceTime;
  final bool autoSave;

  const StatePersistenceWidget({
    super.key,
    required this.key,
    required this.defaultValue,
    required this.builder,
    this.debounceTime = const Duration(milliseconds: 500),
    this.autoSave = true,
  });

  @override
  ConsumerState<StatePersistenceWidget<T>> createState() => _StatePersistenceWidgetState<T>();
}

class _StatePersistenceWidgetState<T> extends ConsumerState<StatePersistenceWidget<T>> {
  late T _value;
  late StatePersistenceService _persistence;

  @override
  void initState() {
    super.initState();
    _persistence = ref.read(statePersistenceProvider);
    _loadState();
  }

  Future<void> _loadState() async {
    final loadedValue = await _persistence.loadState<T>(widget.key);
    setState(() {
      _value = loadedValue ?? widget.defaultValue;
    });
  }

  void _updateValue(T newValue) {
    setState(() {
      _value = newValue;
    });

    if (widget.autoSave) {
      _persistence.saveState(widget.key, newValue, debounceTime: widget.debounceTime);
    }
  }

  @override
  Widget build(BuildContext context) {
    return widget.builder(context, _value, _updateValue);
  }
}
