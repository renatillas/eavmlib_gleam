pub type NVSNamespace =
  String

pub type NVSKey =
  String

pub type ESPError {
  NotFound
  StorageFull
  InvalidParameter
  UnknownError
}

@external(erlang, "eavmlib_gleam_ffi", "esp_deep_sleep")
pub fn deep_sleep(time_ms: Int) -> Nil

@external(erlang, "eavmlib_gleam_ffi", "esp_nvs_get_binary")
pub fn nvs_get_binary(namespace: NVSNamespace, key: NVSKey) -> Result(BitArray, ESPError)

@external(erlang, "eavmlib_gleam_ffi", "esp_nvs_set_binary")
pub fn nvs_set_binary(namespace: NVSNamespace, key: NVSKey, value: BitArray) -> Result(Nil, ESPError)

@external(erlang, "esp", "get_default_mac")
pub fn get_default_mac() -> BitArray

@external(erlang, "esp", "nvs_erase_all")
pub fn nvs_erase_all(namespace: NVSNamespace) -> Result(Nil, ESPError)

@external(erlang, "esp", "nvs_erase_key")
pub fn nvs_erase_key(namespace: NVSNamespace, key: NVSKey) -> Result(Nil, ESPError)

pub fn sleep_forever() -> Nil {
  deep_sleep(0)
}