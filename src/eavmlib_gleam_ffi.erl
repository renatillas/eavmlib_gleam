-module(eavmlib_gleam_ffi).

-export([gpio_init/1, gpio_close/1, attach_interrupt/2, 
         i2c_open/1, i2c_close/1, i2c_read_bytes/3, i2c_write_bytes/3,
         esp_deep_sleep/1, esp_nvs_get_binary/2, esp_nvs_set_binary/3,
         json_encode/1, json_decode/1]).

%% GPIO Functions
gpio_init(Pin) ->
    case gpio:init(Pin) of
        {ok, GPIO} -> {ok, GPIO};
        {error, Reason} -> {error, map_gpio_error(Reason)};
        error -> {error, unknown_error}
    end.

gpio_close(GPIO) ->
    case gpio:close(GPIO) of
        ok -> {ok, nil};
        {error, Reason} -> {error, map_gpio_error(Reason)};
        error -> {error, unknown_error}
    end.

attach_interrupt(Pin, Trigger) ->
    case gpio:attach_interrupt(Pin, map_trigger(Trigger)) of
        ok -> {ok, nil};
        {error, Reason} -> {error, map_gpio_error(Reason)};
        error -> {error, unknown_error}
    end.

%% I2C Functions
i2c_open(Config) ->
    case i2c:open(Config) of
        {ok, I2C} -> {ok, I2C};
        {error, Reason} -> {error, map_i2c_error(Reason)};
        error -> {error, unknown_error}
    end.

i2c_close(I2C) ->
    case i2c:close(I2C) of
        ok -> {ok, nil};
        {error, Reason} -> {error, map_i2c_error(Reason)};
        error -> {error, unknown_error}
    end.

i2c_read_bytes(I2C, Address, Count) ->
    case i2c:read_bytes(I2C, Address, Count) of
        {ok, Data} -> {ok, Data};
        {error, Reason} -> {error, map_i2c_error(Reason)};
        error -> {error, unknown_error}
    end.

i2c_write_bytes(I2C, Address, Data) ->
    case i2c:write_bytes(I2C, Address, Data) of
        ok -> {ok, nil};
        {error, Reason} -> {error, map_i2c_error(Reason)};
        error -> {error, unknown_error}
    end.

%% ESP32 Functions
esp_deep_sleep(TimeMs) ->
    esp:deep_sleep(TimeMs).

esp_nvs_get_binary(Namespace, Key) ->
    case esp:nvs_fetch_binary(Namespace, Key) of
        {ok, Value} -> {ok, Value};
        {error, not_found} -> {error, not_found};
        {error, Reason} -> {error, Reason}
    end.

esp_nvs_set_binary(Namespace, Key, Value) ->
    case esp:nvs_set_binary(Namespace, Key, Value) of
        ok -> {ok, nil};
        {error, Reason} -> {error, Reason}
    end.

%% JSON Functions
json_encode(Term) ->
    case json_encoder:encode(Term) of
        {ok, JSON} -> {ok, JSON};
        {error, Reason} -> {error, Reason}
    end.

json_decode(JSON) ->
    case json_encoder:decode(JSON) of
        {ok, Term} -> {ok, Term};
        {error, Reason} -> {error, Reason}
    end.

%% Helper Functions
map_gpio_error(invalid_pin) -> invalid_pin;
map_gpio_error(configuration_error) -> configuration_error;
map_gpio_error(hardware_error) -> hardware_error;
map_gpio_error(_) -> unknown_error.

map_i2c_error(invalid_address) -> invalid_address;
map_i2c_error(bus_error) -> bus_error;
map_i2c_error(timeout) -> timeout;
map_i2c_error(_) -> unknown_error.

map_trigger(rising) -> rising;
map_trigger(falling) -> falling;
map_trigger(any) -> any;
map_trigger(_) -> any.
