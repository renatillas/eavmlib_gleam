// Example AtomVM application using eavmlib_gleam
// This demonstrates how to use the library on real hardware

import eavmlib_gleam
import eavmlib_gleam/esp

pub fn main() -> Nil {
  blink_led_example()
}

// Blink an LED on GPIO pin 2
pub fn blink_led_example() -> Nil {
  let pin = 2
  
  case eavmlib_gleam.gpio_init(pin) {
    Ok(gpio) -> {
      // Set pin as output
      case eavmlib_gleam.set_pin_mode(pin, eavmlib_gleam.Output) {
        Ok(_) -> {
          // Blink 10 times
          blink_loop(pin, 10)
          let _ = eavmlib_gleam.gpio_close(gpio)
          Nil
        }
        Error(_) -> Nil
      }
    }
    Error(_) -> Nil
  }
}

fn blink_loop(pin: Int, count: Int) -> Nil {
  case count > 0 {
    True -> {
      // Turn LED on
      let _ = eavmlib_gleam.digital_write(pin, eavmlib_gleam.High)
      sleep(500)
      
      // Turn LED off
      let _ = eavmlib_gleam.digital_write(pin, eavmlib_gleam.Low)
      sleep(500)
      
      blink_loop(pin, count - 1)
    }
    False -> Nil
  }
}

// Sleep for milliseconds
fn sleep(ms: Int) -> Nil {
  // In a real AtomVM environment, you might use a proper sleep function
  // For now, this is a placeholder
  case ms {
    _ -> Nil
  }
}