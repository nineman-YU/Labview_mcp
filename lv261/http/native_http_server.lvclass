// HTTP Server Adapter Implementation for LabVIEW 26.1
// Uses native HTTP Server API for HTTP server functionality
//
// Version: 1.0
// Date: 2026-04-22
// Compatible with: LabVIEW 26.1

// Dependencies:
// - LabVIEW 26.1 native HTTP Server API (no external libraries needed)
//
// Key VIs Used:
// - HTTP Server Start.vi - Start the HTTP server (Web & HTTP tab)
// - HTTP Server Stop.vi - Stop the HTTP server
// - HTTP Request.vi - Get request data
// - HTTP Response.vi - Set response data

// Implementation Details:
//
// Start Server (port -> VIRef)
//   Uses: HTTP Server Start.vi (native API)
//   Input: Port number (default: 36987)
//   Output: Server reference (numeric VI Refnum)
//   Error handling: Returns error on port already in use
//
// Stop Server (VIRef)
//   Uses: HTTP Server Stop.vi
//   Input: Server reference
//   Output: Error cluster
//
// Handle Request (path, body -> response)
//   Uses: HTTP Request.vi, HTTP Response.vi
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
// 2. Native HTTP Server receives request
// 3. Parse request: [path, body] = ParseRequest(request_data)
// 4. Parse JSON: [request_obj, error] = ParseJSON(body)
// 5. Extract method: method = GetMember(request_obj, "method")
// 6. Route to handler based on method
// 7. Execute handler and get result
// 8. Build response: [response_body, content_type] = BuildResponse(result)
// 9. Send response via HTTP Response.vi

// Error Codes (per JSON-RPC 2.0):
// -32700: Parse error - Invalid JSON was received
// -32600: Invalid Request - The JSON sent is not a valid Request object
// -32601: Method not found - The method does not exist
// -32602: Invalid params - Invalid method parameters
// -32603: Internal error - Internal JSON-RPC error

// Notes:
// - Native HTTP Server provides better performance than IG HTTP Server
// - HTTPS support built-in (SSL certificates)
// - WebSocket support available in LabVIEW 26.1
