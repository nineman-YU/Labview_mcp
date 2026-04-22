// JSON Adapter Implementation for LabVIEW 26.1
// Uses native JSON APIs for JSON parsing and serialization
//
// Version: 1.0
// Date: 2026-04-22
// Compatible with: LabVIEW 26.1

// Dependencies:
// - LabVIEW 26.1 native JSON APIs (no external libraries needed)
//
// Key VIs Used:
// - From JSON String.vi - Parse JSON string to variant
// - To JSON String.vi - Convert variant to JSON string
// - Build Path.vi - Access JSON path elements

// Implementation Details:
//
// Parse JSON (Text -> Variant)
//   Uses: From JSON String.vi (JSON tab in Functions Palette)
//   Input: JSON text string
//   Output: Variant containing parsed LabVIEW data
//   Error handling: Returns error cluster on parse failure
//
// Stringify JSON (Variant -> Text)
//   Uses: To JSON String.vi
//   Input: Variant containing data
//   Output: JSON text string
//   Error handling: Returns error on serialization failure
//
// Get Member (Object, Path -> Value)
//   Uses: JSON Path API (LabVIEW 26.1+)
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
// - Native JSON APIs provide better performance than JKI JSONText
// - JSON Path support is built into LabVIEW 26.1
// - Variant data types map to LabVIEW types (cluster, array, etc.)
