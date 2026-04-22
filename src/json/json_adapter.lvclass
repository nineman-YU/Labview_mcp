// JSON Adapter Interface - LabVIEW MCP Server Toolkit
//
// This VI class defines the interface for JSON parsing and serialization
// that works across LabVIEW 2022 Q3 (JKI JSONText) and LabVIEW 26.1 (Native JSON)
//
// Version: 1.0
// Date: 2026-04-22
// Compatible with: LabVIEW 2022 Q3, LabVIEW 26.1

// Interface Methods:
//
// 1. Parse JSON (Text -> Variant)
//    Input:  JSON text string
//    Output: Variant containing parsed data
//    Output: Error cluster
//
// 2. Stringify JSON (Variant -> Text)
//    Input:  Variant containing data
//    Output: JSON text string
//    Output: Error cluster
//
// 3. Get Member (Object, Path -> Value)
//    Input:  JSON object variant
//    Input:  Path string (e.g., "params.arguments")
//    Output: Value at path
//
// 4. Create Object ()
//    Output: Empty JSON object variant
//
// 5. Set Member (Object, Path, Value)
//    Input:  JSON object variant
//    Input:  Path string
//    Input:  Value to set
//    Output: Modified object variant

// JSON-RPC 2.0 Message Structure:
// {
//   "jsonrpc": "2.0",
//   "id": <integer>,
//   "method": "<string>",
//   "params": <object>,
//   "result": <object>,    // optional
//   "error": <object>      // optional
// }

// Error Response Format:
// {
//   "code": <integer>,
//   "message": "<string>",
//   "data": <any>
// }

// Compatibility Notes:
// - LabVIEW 2022 Q3: Uses JKI JSONText library
// - LabVIEW 26.1: Uses native JSON APIs (From JSON String, To JSON String)
// - This interface provides unified access to both

// Usage Pattern:
// 1. Parse incoming JSON: ParseJSON(incoming_text) -> variant
// 2. Extract method: GetMember(parsed, "method") -> string
// 3. Extract params: GetMember(parsed, "params") -> variant
// 4. Process request
// 5. Build response: CreateObject()
// 6. Set result: SetMember(response, "result", result_data)
// 7. Set jsonrpc: SetMember(response, "jsonrpc", "2.0")
// 8. Set id: SetMember(response, "id", request_id)
// 9. Stringify: StringifyJSON(response) -> outgoing_text

// This is a VI Class definition file (.lvclass)
// Implementation files:
// - lv2022/json/jki_json_adapter.lvclass (JKI JSONText implementation)
// - lv261/json/native_json_adapter.lvclass (Native JSON implementation)
