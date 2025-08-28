// Example I2C sensor reading using eavmlib_gleam
// This demonstrates reading from a temperature sensor

import eavmlib_gleam/i2c
import eavmlib_gleam/json
import eavmlib_gleam/esp

pub fn main() -> Nil {
  read_sensor_example()
}

pub fn read_sensor_example() -> Nil {
  // Configure I2C (SDA=21, SCL=22, 100kHz)
  let config = i2c.create_config(21, 22, 100_000)
  
  case i2c.open(config) {
    Ok(i2c_bus) -> {
      // Read from temperature sensor at address 0x48
      case i2c.read_bytes(i2c_bus, 0x48, 2) {
        Ok(data) -> {
          // Process sensor data and create JSON
          let temperature = process_temperature_data(data)
          let json_data = create_sensor_json(temperature)
          
          // Store in NVS
          store_reading(json_data)
          
          let _ = i2c.close(i2c_bus)
          Nil
        }
        Error(_) -> {
          let _ = i2c.close(i2c_bus)
          Nil
        }
      }
    }
    Error(_) -> Nil
  }
}

fn process_temperature_data(data: BitArray) -> Float {
  // In a real implementation, this would process the actual sensor data
  // For now, return a mock temperature
  25.3
}

fn create_sensor_json(temperature: Float) -> String {
  let sensor_data = json.object([
    #("temperature", json.number(temperature)),
    #("humidity", json.number(60.0)),
    #("timestamp", json.number(1640995200.0)),
    #("sensor_id", json.string("temp_01"))
  ])
  
  case json.encode(sensor_data) {
    Ok(json_string) -> json_string
    Error(_) -> "{\"error\": \"encoding_failed\"}"
  }
}

fn store_reading(json_data: String) -> Nil {
  let data_bytes = <<json_data:utf8>>
  case esp.nvs_set_binary("sensors", "last_reading", data_bytes) {
    Ok(_) -> Nil
    Error(_) -> Nil
  }
}