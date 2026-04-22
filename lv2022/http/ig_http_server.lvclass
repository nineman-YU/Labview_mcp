// HTTP Server Adapter Implementation for LabVIEW 2022 Q3
// Uses IG HTTP Server Toolkit for HTTP server functionality
//
// Version: 1.0
// Date: 2026-04-22
// Compatible with: LabVIEW 2022 Q3

// Dependencies:
// - illuminatedg_lib_ig_http_utils (IG HTTP Server Toolkit) v1.1.0.54+
//
// VI Package Manager: Install illuminatedg_lib_ig_http_utils
// Library Reference: IlluminatedG -> HTTP -> Server
//
// Key VIs Used:
// - IG HTTP Server Start.vi - Start the HTTP server
// - IG HTTP Server Stop.vi - Stop the HTTP server
// - IG HTTP Request Parse.vi - Parse incoming request
// - IG HTTP Response Build.vi - Build response

// Implementation Details:
//
// Start Server (port -> VIRef)
//   Uses: IG HTTP Server Start.vi
//   Input: Port number (default: 36987)
//   Output: Server reference (numeric VI Refnum)
//   Error handling: Returns error on port already in use
//
// Stop Server (VIRef)
//   Uses: IG HTTP Server Stop.vi
//   Input: Server reference
//   Output: Error cluster
//
// Handle Request (path, body -> response)
//   Uses: IG HTTP Request Parse.vi, IG HTTP Response Build.vi
//   Input: Path string, Request body JSON text
//   Output: Response body JSON text, Content type, Status code
//
// Request Parsing:
//   - Extract method from HTTP header
//   - Extract path from request URL
//   - Extract body from request content
//   - Parse JSON from body
//
// Response Building:
//   - Build JSON response body
//   - Set Content-Type header to application/json
//   - Set Content-Length header
//   - Set appropriate status code (200, 400, 404, 500)

// JSON-RPC 2.0 Compliance:
// - Validates jsonrpc field = "2.0"
// - Validates id is integer or string
// - Validates method is string
// - Handles params as object or null
// - Returns proper error format with code, message, data

// Example Request Flow:
//
// 1. Client sends POST to http://localhost:36987/mcp/server
// 2. IG HTTP Server receives request
// 3. Parse request: [path, body] = ParseRequest(request_data)
// 4. Parse JSON: [request_obj, error] = ParseJSON(body)
// 5. Extract method: method = GetMember(request_obj, "method")
// 6. Route to handler based on method
// 7. Execute handler and get result
// 8. Build response: [response_body, content_type] = BuildResponse(result)
// 9. Send response via IG HTTP Response Build.vi

// Error Codes (per JSON-RPC 2.0):
// -32700: Parse error - Invalid JSON was received
// -32600: Invalid Request - The JSON sent is not a valid Request object
// -32601: Method not found - The method does not exist
// -32602: Invalid params - Invalid method parameters
// -32603: Internal error - Internal JSON-RPC error

// Notes:
// - IG HTTP Server uses 0.0.0.0 by default (all interfaces)
// - Server runs in background until Stop is called
// - Multiple concurrent connections supported by IG HTTP Server
