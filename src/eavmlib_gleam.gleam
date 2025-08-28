pub type Pin =
  Int

pub type Level {
  High
  Low
}

pub type Direction {
  Input
  Output
  OutputOpenDrain
}

pub type Pull {
  Floating
  Up
  Down
}

pub type Trigger {
  Rising
  Falling
  Any
}

pub type GPIOError {
  InvalidPin
  ConfigurationError
  HardwareError
  UnknownError
}

pub type GPIO

@external(erlang, "gpio", "digital_read")
pub fn digital_read(pin: Pin) -> Result(Level, GPIOError)

@external(erlang, "gpio", "digital_write")
pub fn digital_write(pin: Pin, level: Level) -> Result(Nil, GPIOError)

@external(erlang, "gpio", "set_pin_mode")
pub fn set_pin_mode(pin: Pin, direction: Direction) -> Result(Nil, GPIOError)

@external(erlang, "gpio", "set_pin_pull")
pub fn set_pin_pull(pin: Pin, pull: Pull) -> Result(Nil, GPIOError)

@external(erlang, "eavmlib_gleam_ffi", "gpio_init")
pub fn gpio_init(pin: Pin) -> Result(GPIO, GPIOError)

@external(erlang, "eavmlib_gleam_ffi", "gpio_close")
pub fn gpio_close(gpio: GPIO) -> Result(Nil, GPIOError)

@external(erlang, "eavmlib_gleam_ffi", "attach_interrupt")
pub fn attach_interrupt(pin: Pin, trigger: Trigger) -> Result(Nil, GPIOError)

pub fn main() -> Nil {
  case gpio_init(2) {
    Ok(_gpio) -> {
      case set_pin_mode(2, Output) {
        Ok(_) -> {
          case digital_write(2, High) {
            Ok(_) -> Nil
            Error(_) -> Nil
          }
        }
        Error(_) -> Nil
      }
    }
    Error(_) -> Nil
  }
}
