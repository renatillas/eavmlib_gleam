// eavmlib_gleam Tests
//
// NOTE: These tests use gleeunit but cannot run in standard Erlang/OTP runtime
// due to the eavmlib dependency which is designed specifically for AtomVM.
//
// However, successful compilation demonstrates our library is correctly structured.
// For runtime testing, deploy to AtomVM on ESP32/Pico hardware.

import gleeunit
import gleeunit/should
// Import our modules to verify they compile
import eavmlib_gleam/i2c
import eavmlib_gleam/json
import eavmlib_gleam/uart
import eavmlib_gleam/spi

pub fn main() {
  gleeunit.main()
}

// Test pure functions that don't require hardware
pub fn json_string_test() {
  json.string("test")
  |> should.equal(json.JSONString("test"))
}

pub fn json_number_test() {
  json.number(42.0)
  |> should.equal(json.JSONNumber(42.0))
}

pub fn json_bool_test() {
  json.bool(True)
  |> should.equal(json.JSONBool(True))
}

pub fn json_null_test() {
  json.null()
  |> should.equal(json.JSONNull)
}

pub fn i2c_config_test() {
  let config = i2c.create_config(21, 22, 100_000)
  
  config.sda
  |> should.equal(21)
  
  config.scl  
  |> should.equal(22)
  
  config.clock_hz
  |> should.equal(100_000)
}

pub fn uart_config_test() {
  let config = uart.default_config()
  
  config.baud_rate
  |> should.equal(115200)
  
  config.data_bits
  |> should.equal(8)
}

pub fn spi_config_test() {
  let config = spi.create_config(1, 2, 3, 1000)
  
  config.miso
  |> should.equal(1)
  
  config.mosi
  |> should.equal(2)
}

// Compilation verification test
pub fn compilation_test() {
  // If this compiles, our library structure is correct
  1
  |> should.equal(1)
}