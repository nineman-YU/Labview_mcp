# LabVIEW MCP Server Toolkit v1.0

A toolkit to host Model Context Protocol (MCP) servers from LabVIEW, enabling LLMs (ChatGPT, Claude) to control LabVIEW applications via HTTP. This version is compatible with **LabVIEW 2022 Q3**.

## Overview

This toolkit implements the Model Context Protocol (MCP) using JSON-RPC 2.0 over HTTP POST requests. It allows LabVIEW applications to expose tools, prompts, and resources to LLMs.

### Key Features

- **JSON-RPC 2.0** protocol implementation over HTTP
- **MCP Objects**: Tools, Prompts, and Resources
- **Version Compatible**: Works with LabVIEW 2022 Q3 and 26.1
- **HTTP Server**: Configurable port (default: 36987)
- **Tested Clients**: Claude Desktop, ChatGPT

## Requirements

### LabVIEW Version

| Toolkit Version | LabVIEW | IG HTTP Server | JKI JSONText |
|-----------------|---------|----------------|--------------|
| 1.0.0 | 2022 Q3 | 22.0.0+ | 2022.4.0+ |
| 1.1.0 | 2023 Q2 | 23.0.0+ | 2023.1.0+ |
| 2.0.0 | 26.1 | Native | Native |

### Dependencies (LabVIEW 2022 Q3)

Install these via VI Package Manager (VIPM):

| Package | Version | Purpose |
|---------|---------|---------|
| `illuminatedg_lib_ig_http_utils` | >= 1.1.0.54 | HTTP server utilities |
| `jdp_science_jsontext` | >= 1.9.1.125 | JSON parsing and serialization |

## Installation

### Step 1: Install Dependencies

1. Open LabVIEW 2022 Q3
2. Launch VI Package Manager (VIPM)
3. Install `illuminatedg_lib_ig_http_utils` (IG HTTP Server Toolkit)
4. Install `jdp_science_jsontext` (JKI JSONText)

### Step 2: Copy Toolkit Files

Copy the contents of the `src/` folder to your LabVIEW project directory.

### Step 3: Run the Server

Open and run `src/mcp_server_main.vi` to start the MCP server.

## Quick Start

### Example: Create a Simple Calculator Tool

1. Create a new VI called `calculator.vi` with the following connector pane:

```
Input:
  - a (numeric)
  - b (numeric)
  - operation (string)

Output:
  - result (numeric)
  - error (boolean)
```

2. Add the tool to your server:

```labview
// Pseudocode for adding a tool
tool_id = Add Tool("calculator", "calculator.vi")
Set Parameter(tool_id, "a", "numeric", "input")
Set Parameter(tool_id, "b", "numeric", "input")
Set Parameter(tool_id, "operation", "string", "input")
```

3. Start the server and call the tool from your LLM:

```json
{
  "jsonrpc": "2.0",
  "id": 1,
  "method": "tools/call",
  "params": {
    "name": "calculator",
    "arguments": {
      "a": 5,
      "b": 3,
      "operation": "add"
    }
  }
}
```

## Project Structure

```
LabVIEW_MCP_Server_Toolkit/
├── src/                    # Core toolkit VIs
│   ├── mcp/               # MCP protocol handlers
│   ├── http/              # HTTP server adapters
│   ├── json/              # JSON parsing adapters
│   └── mcp_server_main.vi # Main entry point
├── lv2022/                # LabVIEW 2022 Q3 specific code
├── lv261/                 # LabVIEW 26.1 specific code
├── examples/              # Example implementations
├── tests/                 # Test fixtures
├── docs/                  # Documentation
└── README.md              # This file
```

## Supported MCP Methods

| Method | Description |
|--------|-------------|
| `tools/list` | List available tools |
| `tools/call` | Execute a tool |
| `prompts/list` | List available prompts |
| `prompts/get` | Get a prompt template |
| `resources/list` | List available resources |
| `resources/read` | Read a resource |

## Configuration

Create a `config.json` file to customize the server:

```json
{
  "server": {
    "port": 36987,
    "endpoint": "/mcp/server"
  },
  "tools": [
    {
      "name": "my_tool",
      "vi_path": "my_tool.vi",
      "description": "My custom tool"
    }
  ]
}
```

## Version Compatibility

### LabVIEW 2022 Q3

- Uses deprecated WebServer VIs for HTTP
- Requires JKI JSONText for JSON handling
- Requires IG HTTP Server Toolkit

### LabVIEW 26.1

- Uses native HTTP Server API
- Uses native JSON APIs
- No external dependencies required

## Examples

See the `examples/` folder for complete working examples:

- `example_tool_calculator.vi` - Basic calculator tool
- `example_prompt_template.vi` - Prompt template example
- `example_resource_file.vi` - File resource example

## Testing

Run the test suite:

```labview
tests/test_runner.vi
```

## License

MIT License - See LICENSE file for details.

## Contributing

1. Fork the repository
2. Create a branch (`git checkout -b feature/amazing-feature`)
3. Commit changes (`git commit -m 'Add amazing feature'`)
4. Push to branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## Troubleshooting

### Common Issues

1. **IG HTTP Server not found**: Ensure VIPM has installed the IG HTTP Server Toolkit
2. **JSON parsing errors**: Verify JKI JSONText is installed and accessible
3. **Port already in use**: Change the port in config.json

## Author

Original implementation by JanGoebel
LabVIEW 2022 Q3 port by [Your Name]

## Acknowledgments

- JanGoebel for the original LabVIEW-MCP-Server-Toolkit
- National Instruments for LabVIEW
- All contributors and users of this toolkit
