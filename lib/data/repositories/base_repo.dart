abstract class BaseRepo<T> {
  Future<List<T>> getAll(int page);
  Future<T?> getById(String id);
  Future<T?> create(T entity);
  Future<T?> update(T entity, String id);
  Future<T?> delete(String id);
}
