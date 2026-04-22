// JSON Adapter Implementation for LabVIEW 2022 Q3
// Uses JKI JSONText library for JSON parsing and serialization
//
// Version: 1.0
// Date: 2026-04-22
// Compatible with: LabVIEW 2022 Q3

// Dependencies:
// - jdp_science_jsontext (JKI JSONText) v1.9.1.125+
//
// VI Package Manager: Install jdp_science_jsontext
// Library Reference: JKI Science VIs -> JSON -> JSON Text
//
// Key VIs Used:
// - JSON Text To Data.vi - Parse JSON string to variant
// - Data To JSON Text.vi - Convert variant to JSON string
// - JSON Path To String.vi - Extract values using JSON path

// Implementation Details:
//
// Parse JSON (Text -> Variant)
//   Uses: JSON Text To Data.vi
//   Input: JSON text string
//   Output: Variant containing parsed LabVIEW data
//   Error handling: JKI JSONText returns errors on parse failure
//
// Stringify JSON (Variant -> Text)
//   Uses: Data To JSON Text.vi
//   Input: Variant containing data
//   Output: JSON text string
//   Error handling: Returns error on serialization failure
//
// Get Member (Object, Path -> Value)
//   Uses: JSON Path To String.vi (extracts value at path)
//   Input: Parsed JSON variant
//   Input: JSON path (e.g., "params.arguments")
//   Output: Value at specified path
//
// Create Object ()
//   Returns: Empty cluster (LabVIEW equivalent of JSON object)
//
// Set Member (Object, Path, Value)
//   Uses: Build Array/Build Cluster to add members
//   Input: Object variant
//   Input: Path string
//   Input: Value to add
//   Output: Modified object variant

// JSON-RPC 2.0 Compliance:
// - Validates jsonrpc field = "2.0"
// - Validates id is integer or string
// - Validates method is string
// - Handles params as object or null
// - Returns proper error format with code, message, data

// Example Usage:
//
// 1. Parse request:
//    [request_variant, error] = ParseJSON(request_text)
//
// 2. Extract method:
//    method = GetMember(request_variant, "method")
//
// 3. Extract params:
//    params = GetMember(request_variant, "params")
//
// 4. Build response:
//    response = CreateObject()
//    response = SetMember(response, "jsonrpc", "2.0")
//    response = SetMember(response, "id", request_id)
//    response = SetMember(response, "result", result_data)
//
// 5. Send response:
//    response_text = StringifyJSON(response)

// Error Codes (per JSON-RPC 2.0):
// -32700: Parse error - Invalid JSON was received
// -32600: Invalid Request - The JSON sent is not a valid Request object
// -32601: Method not found - The method does not exist
// -32602: Invalid params - Invalid method parameters
// -32603: Internal error - Internal JSON-RPC error

// Notes:
// - JKI JSONText uses '.' as path separator
// - JSON Path To String returns empty string on path not found
// - Variant data types map to LabVIEW types (cluster, array, etc.)
