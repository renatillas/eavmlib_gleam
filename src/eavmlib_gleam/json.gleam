pub type JSONValue {
  JSONString(String)
  JSONNumber(Float)
  JSONBool(Bool)
  JSONNull
  JSONArray(List(JSONValue))
  JSONObject(List(#(String, JSONValue)))
}

pub type JSONError {
  ParseError
  EncodeError
  UnknownError
}

@external(erlang, "eavmlib_gleam_ffi", "json_encode")
pub fn encode(value: JSONValue) -> Result(String, JSONError)

@external(erlang, "eavmlib_gleam_ffi", "json_decode")
pub fn decode(json: String) -> Result(JSONValue, JSONError)

pub fn string(value: String) -> JSONValue {
  JSONString(value)
}

pub fn number(value: Float) -> JSONValue {
  JSONNumber(value)
}

pub fn int(value: Int) -> JSONValue {
  JSONNumber(int_to_float(value))
}

pub fn bool(value: Bool) -> JSONValue {
  JSONBool(value)
}

pub fn null() -> JSONValue {
  JSONNull
}

pub fn array(values: List(JSONValue)) -> JSONValue {
  JSONArray(values)
}

pub fn object(pairs: List(#(String, JSONValue))) -> JSONValue {
  JSONObject(pairs)
}

@external(erlang, "erlang", "float")
fn int_to_float(value: Int) -> Float