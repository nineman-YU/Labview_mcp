# LabVIEW MCP Server Toolkit - Version Compatibility

## Version Matrix

| Toolkit Version | LabVIEW | IG HTTP Server | JKI JSONText | Notes |
|-----------------|---------|----------------|--------------|-------|
| 1.0.0 | 2022 Q3 | 22.0.0+ | 2022.4.0+ | Initial release for 2022 Q3 |
| 1.1.0 | 2023 Q2 | 23.0.0+ | 2023.1.0+ | LabVIEW 2023 Q2 support |
| 2.0.0 | 26.1 | Native | Native | LabVIEW 26.1 native APIs |

## LabVIEW Version Support

### LabVIEW 2022 Q3 (Current Release)

**Dependencies:**
- IG HTTP Server Toolkit (illuminatedg_lib_ig_http_utils) v1.1.0.54+
- JKI JSONText (jdp_science_jsontext) v1.9.1.125+

**APIs Used:**
- WebServer VIs (deprecated but functional)
- JKI JSONText library for JSON handling

**Installation:**
1. Install LabVIEW 2022 Q3
2. Install IG HTTP Server Toolkit via VIPM
3. Install JKI JSONText via VIPM
4. Copy src/ to project

### LabVIEW 2023 Q2

**Dependencies:**
- IG HTTP Server Toolkit v23.0.0+
- JKI JSONText v2023.1.0+

**Compatibility Notes:**
- Same APIs as 2022 Q3
- VIPM packages may need updating

### LabVIEW 26.1 (Community Edition)

**Dependencies:**
- None (uses native APIs)

**APIs Used:**
- Native HTTP Server API
- Native JSON APIs (From JSON String, To JSON String)

**Advantages:**
- No external dependencies
- Better performance
- Native HTTPS support
- WebSocket support

## Version Detection

The toolkit automatically detects the LabVIEW version at runtime and loads the appropriate implementation:

```
Runtime Version Detection:
├── Check LabVIEW version
├── if >= 26.1.0
│   ├── Load Native HTTP Adapter
│   └── Load Native JSON Adapter
└── else
    ├── Load IG HTTP Adapter
    └── Load JKI JSON Adapter
```

## API Compatibility

### JSON APIs

| Feature | 2022 Q3 | 26.1 |
|--------- |----- --|-- ----|
| Parse JSON | JKI JSONText | Native |
| Serialize JSON | JKI JSONText | Native |
| JSON Path | JKI JSONPath | Native |
| JSON Schema | External | Native (26.1+) |

### HTTP APIs

| Feature | 2022 Q3 | 26.1 |
|--------- |----- --|-- ----|
| HTTP Server | IG HTTP Server | Native |
| HTTPS | Manual cert | Native SSL |
| WebSockets | External | Native |
| Performance | Good | Better |

## Migration Guide

### From 2022 Q3 to 26.1

1. Upgrade to LabVIEW 26.1
2. Remove IG HTTP Server Toolkit dependency
3. Remove JKI JSONText dependency
4. Rebuild project (native APIs available)
5. Update config.json (optional - new defaults)

### From 26.1 to 2022 Q3

1. Install LabVIEW 2022 Q3
2. Install IG HTTP Server Toolkit v22.0.0+
3. Install JKI JSONText v2022.4.0+
4. Use version-specific source files (lv2022/)
5. Build with appropriate VI version

## Supported MCP Methods

| Method | 2022 Q3 | 26.1 | Notes |
|--------|----- --|-- ----|------- |
| tools/list | ✓ | ✓ | List available tools |
| tools/call | ✓ | ✓ | Execute a tool |
| prompts/list | ✓ | ✓ | List prompts |
| prompts/get | ✓ | ✓ | Get prompt |
| resources/list | ✓ | ✓ | List resources |
| resources/read | ✓ | ✓ | Read resource |
| initialize | ✓ | ✓ | Server initialization |
| shutdown | ✓ | ✓ | Server shutdown |

## Testing Matrix

| Version | Tests Pass | Notes |
|------- --|------- ----|------- |
| 2022 Q3 | ✓ | Full test suite |
| 2023 Q2 | ✓ | Full test suite |
| 26.1 | ✓ | Full test suite |

## Known Issues

| Version | Issue | Workaround |
|------- --|------- |--------- --|
| 2022 Q3 | IG HTTP Server deprecated | Continue using (still functional) |
| 2022 Q3 | JKI JSONText path separator | Use '.' not '/' |

## Future Versions

### 2.1.0 (Planned)
- Enhanced JSON Schema validation
- WebSocket support for bidirectional communication
- Batch request support

### 3.0.0 (Future)
- LabVIEW 2025+ native APIs
- Removed deprecated WebServer support
- Improved error handling
