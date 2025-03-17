abstract class BaseRepo<T> {
  Future<List<T>> getAll();
  Future<T> getById(String id);
  Future<void> create(T entity);
  Future<void> update(T entity, String id);
  Future<void> delete(String id);
}
