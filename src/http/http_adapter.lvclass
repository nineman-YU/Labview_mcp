// HTTP Server Adapter Interface - LabVIEW MCP Server Toolkit
//
// This VI class defines the interface for HTTP server functionality
// that works across LabVIEW 2022 Q3 (IG HTTP Server) and LabVIEW 26.1 (Native HTTP)
//
// Version: 1.0
// Date: 2026-04-22
// Compatible with: LabVIEW 2022 Q3, LabVIEW 26.1

// Interface Methods:
//
// 1. Start Server (port -> VIRef)
//    Input:  Port number (default: 36987)
//    Output: Server reference (VI Refnum)
//    Output: Error cluster
//
// 2. Stop Server (VIRef)
//    Input:  Server reference
//    Output: Error cluster
//
// 3. Handle Request (path, body -> response)
//    Input:  Path string (e.g., "/mcp/server")
//    Input:  Request body (JSON text)
//    Output: Response body (JSON text)
//    Output: Content type (string)
//    Output: Status code (integer)
//
// 4. Set Request Handler (VIRef, handler VI)
//    Input:  Server reference
//    Input:  Handler VI reference
//    Output: Error cluster

// HTTP Request Format:
// POST /mcp/server HTTP/1.1
// Content-Type: application/json
// Content-Length: <length>
//
// { "jsonrpc": "2.0", "id": 1, "method": "...", "params": {...} }

// HTTP Response Format:
// HTTP/1.1 200 OK
// Content-Type: application/json
// Content-Length: <length>
//
// { "jsonrpc": "2.0", "id": 1, "result": {...} }

// Compatibility Notes:
// - LabVIEW 2022 Q3: Uses IG HTTP Server Toolkit (illuminatedg_lib_ig_http_utils)
// - LabVIEW 26.1: Uses native HTTP Server API
// - This interface provides unified access to both

// Usage Pattern:
// 1. Start server: server_ref = StartServer(36987)
// 2. Set handler: SetRequestHandler(server_ref, HandleRequest_VI)
// 3. Server runs until stopped
// 4. Stop server: StopServer(server_ref)

// Error Handling:
// - Return HTTP 400 for malformed requests
// - Return HTTP 404 for unknown paths
// - Return HTTP 500 for internal errors
// - JSON-RPC error codes in response body
