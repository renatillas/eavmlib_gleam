pub type I2C

pub type I2CConfig {
  I2CConfig(sda: Int, scl: Int, clock_hz: Int)
}

pub type I2CError {
  InvalidAddress
  BusError
  Timeout
  UnknownError
}

pub type Address =
  Int

@external(erlang, "eavmlib_gleam_ffi", "i2c_open")
pub fn open(config: I2CConfig) -> Result(I2C, I2CError)

@external(erlang, "eavmlib_gleam_ffi", "i2c_close")
pub fn close(i2c: I2C) -> Result(Nil, I2CError)

@external(erlang, "eavmlib_gleam_ffi", "i2c_read_bytes")
pub fn read_bytes(i2c: I2C, address: Address, count: Int) -> Result(BitArray, I2CError)

@external(erlang, "eavmlib_gleam_ffi", "i2c_write_bytes")
pub fn write_bytes(i2c: I2C, address: Address, data: BitArray) -> Result(Nil, I2CError)

pub fn create_config(sda: Int, scl: Int, clock_hz: Int) -> I2CConfig {
  I2CConfig(sda: sda, scl: scl, clock_hz: clock_hz)
}