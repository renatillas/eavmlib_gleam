pub type SPI

pub type SPIConfig {
  SPIConfig(
    miso: Int,
    mosi: Int,
    sclk: Int,
    clock_hz: Int,
    mode: SPIMode,
  )
}

pub type SPIMode {
  Mode0
  Mode1
  Mode2
  Mode3
}

pub type SPIError {
  ConfigurationError
  TransferError
  UnknownError
}

@external(erlang, "spi", "open")
pub fn open(config: SPIConfig) -> Result(SPI, SPIError)

@external(erlang, "spi", "close")
pub fn close(spi: SPI) -> Result(Nil, SPIError)

@external(erlang, "spi", "transfer")
pub fn transfer(spi: SPI, data: BitArray) -> Result(BitArray, SPIError)

@external(erlang, "spi", "write")
pub fn write(spi: SPI, data: BitArray) -> Result(Nil, SPIError)

@external(erlang, "spi", "read")
pub fn read(spi: SPI, count: Int) -> Result(BitArray, SPIError)

pub fn create_config(miso: Int, mosi: Int, sclk: Int, clock_hz: Int) -> SPIConfig {
  SPIConfig(miso: miso, mosi: mosi, sclk: sclk, clock_hz: clock_hz, mode: Mode0)
}