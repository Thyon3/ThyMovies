import 'package:dartz/dartz.dart';
import '../exceptions/failure.dart';

/// Base interface for all repositories in the application
/// 
/// Repositories are responsible for data access and abstraction
/// between the data layer and the domain layer
abstract class BaseRepository<T, ID> {
  /// Find an entity by its ID
  Future<Either<Failure, T>> findById(ID id);
  
  /// Find all entities
  Future<Either<Failure, List<T>>> findAll();
  
  /// Save an entity (create or update)
  Future<Either<Failure, T>> save(T entity);
  
  /// Delete an entity by its ID
  Future<Either<Failure, void>> delete(ID id);
  
  /// Check if an entity exists
  Future<Either<Failure, bool>> exists(ID id);
}

/// Base interface for repositories that support pagination
abstract class PaginatedRepository<T> extends BaseRepository<T, String> {
  /// Find entities with pagination
  Future<Either<Failure, PaginatedResult<T>>> findPaginated({
    required int page,
    required int limit,
    String? search,
    Map<String, dynamic>? filters,
  });
}

/// Result class for paginated responses
class PaginatedResult<T> {
  final List<T> items;
  final int currentPage;
  final int totalPages;
  final int totalItems;
  final bool hasNextPage;
  final bool hasPreviousPage;
  
  const PaginatedResult({
    required this.items,
    required this.currentPage,
    required this.totalPages,
    required this.totalItems,
    required this.hasNextPage,
    required this.hasPreviousPage,
  });
  
  /// Create a copy with updated values
  PaginatedResult<T> copyWith({
    List<T>? items,
    int? currentPage,
    int? totalPages,
    int? totalItems,
    bool? hasNextPage,
    bool? hasPreviousPage,
  }) {
    return PaginatedResult<T>(
      items: items ?? this.items,
      currentPage: currentPage ?? this.currentPage,
      totalPages: totalPages ?? this.totalPages,
      totalItems: totalItems ?? this.totalItems,
      hasNextPage: hasNextPage ?? this.hasNextPage,
      hasPreviousPage: hasPreviousPage ?? this.hasPreviousPage,
    );
  }
}
