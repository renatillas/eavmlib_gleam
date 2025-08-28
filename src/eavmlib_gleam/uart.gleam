pub type UART

pub type UARTConfig {
  UARTConfig(
    baud_rate: Int,
    data_bits: Int,
    stop_bits: Int,
    parity: Parity,
    flow_control: FlowControl,
  )
}

pub type Parity {
  ParityNone
  Even
  Odd
}

pub type FlowControl {
  FlowNone
  Hardware
}

pub type UARTError {
  ConfigurationError
  BufferFull
  Timeout
  UnknownError
}

@external(erlang, "uart", "open")
pub fn open(config: UARTConfig) -> Result(UART, UARTError)

@external(erlang, "uart", "close")
pub fn close(uart: UART) -> Result(Nil, UARTError)

@external(erlang, "uart", "read")
pub fn read(uart: UART, count: Int) -> Result(BitArray, UARTError)

@external(erlang, "uart", "write")
pub fn write(uart: UART, data: BitArray) -> Result(Nil, UARTError)

pub fn default_config() -> UARTConfig {
  UARTConfig(
    baud_rate: 115200,
    data_bits: 8,
    stop_bits: 1,
    parity: ParityNone,
    flow_control: FlowNone,
  )
}