abstract class RemoteConfigInterface {
  dynamic get(String key);
  dynamic getAll();
  Future<void> refresh();
}
