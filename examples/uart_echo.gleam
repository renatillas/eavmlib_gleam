// Example UART echo server using eavmlib_gleam
// This demonstrates UART communication

import eavmlib_gleam/uart

pub fn main() -> Nil {
  uart_echo_example()
}

pub fn uart_echo_example() -> Nil {
  // Use default UART configuration (115200 baud, 8N1)
  let config = uart.default_config()
  
  case uart.open(config) {
    Ok(uart_port) -> {
      echo_loop(uart_port, 10) // Echo 10 messages
      let _ = uart.close(uart_port)
      Nil
    }
    Error(_) -> Nil
  }
}

fn echo_loop(uart_port: uart.UART, count: Int) -> Nil {
  case count > 0 {
    True -> {
      case uart.read(uart_port, 64) {
        Ok(data) -> {
          // Echo the data back
          let _ = uart.write(uart_port, data)
          echo_loop(uart_port, count - 1)
        }
        Error(_) -> echo_loop(uart_port, count - 1)
      }
    }
    False -> Nil
  }
}