# .NET Install Command Exploration Plan

## Background

This document outlines our exploration of implementing a `dotnet install` command similar to `cargo install` and `go install`. The goal is to understand the correct shape and behavior for such a feature by studying existing ecosystems and creating realistic test scenarios.

## Research Findings

### Cargo Install vs Go Install Analysis

**Cargo Install:**
- **Primary use case**: Interactive installation of developer tools and CLI applications
- **Installation location**: Always user-global (`~/.cargo/bin` by default)
- **CI/CD usage**: Limited - mainly for installing build tools, not for packaging applications
- **Philosophy**: "Install once, use everywhere" - tools become part of your development environment

**Go Install:**
- **Primary use case**: More flexible - both interactive tool installation and build-time binary creation
- **Installation location**: User-global by default (`$GOPATH/bin` or `$HOME/go/bin`), but configurable
- **CI/CD usage**: Common for both installing tools and building final artifacts
- **Philosophy**: More versatile - can serve as both tool installer and build command

### Key Behavioral Patterns

1. **Both tools are primarily designed for interactive developer use**, but Go is more flexible for CI/CD
2. **Location control varies**: Cargo has limited control, Go offers more flexibility
3. **Build isolation**: Both maintain clean separation from current project dependencies when installing tools

## Test Workspace Design

We created a multi-repo simulation to test realistic `dotnet install` scenarios:

### Project Structure

```
dotnet-install/
├── Directory.Build.props          # Shared build configuration
├── GetTimestamp/                  # Library project
│   ├── GetTimestamp.csproj
│   ├── TimestampProvider.cs
│   └── build.sh
├── Timestamper/                   # Tool project (depends on GetTimestamp)
│   ├── Timestamper.csproj
│   ├── Program.cs
│   ├── nuget.config
│   └── build.sh
├── Timestamps/                    # Tool project (uses Timestamper)
│   ├── Timestamps.csproj
│   ├── Program.cs
│   └── build.sh
├── ci-build.sh                    # Orchestration script
├── local-feed/                    # Local NuGet packages
├── bin/                          # Installed tools
└── test-data.txt                 # Test file
```

### Project Relationships

1. **GetTimestamp**: Library that provides ISO timestamp generation
   - Packed to local NuGet feed
   - Represents a reusable component

2. **Timestamper**: Tool that adds timestamps to files
   - Depends on GetTimestamp library via local feed
   - Built with `PackAsTool=true`
   - Installed to local `bin/` directory

3. **Timestamps**: Tool that analyzes timestamps in files
   - Uses `timestamper` tool via shell execution
   - Counts and reports time differences
   - Also packaged as a tool

### Build Pipeline

The `ci-build.sh` script simulates a multi-repo CI/CD environment:

1. **Library Build**: Pack GetTimestamp to local feed
2. **Tool Build & Install**: Pack and install Timestamper tool
3. **Tool Build & Install**: Pack and install Timestamps tool
4. **Integration Test**: Use tools together to demonstrate functionality

## Key Insights for `dotnet install`

### Installation Patterns

1. **User-global by default** (`~/.dotnet/bin`) for consistency with cargo/go
2. **Configurable installation location** for CI/CD scenarios
3. **Always production builds** - no debug mode for installed tools

### Design Principles

Based on our analysis, `dotnet install` should:

1. **Support both interactive and CI/CD use cases** (Go model over Cargo model)
2. **Default to user-global installation** with override options
3. **Build in isolation** from current project dependencies
4. **Always use release configuration** for consistency
5. **Support installation from**:
   - Current project
   - Local paths
   - NuGet packages
   - Git repositories

### Technical Considerations

1. **Native AOT compatibility**: Tools should work with both regular and AOT compilation
2. **Tool packaging**: Leverage existing `PackAsTool` infrastructure
3. **Feed management**: Support custom package sources for enterprise scenarios
4. **Cross-platform**: Ensure tools work across Windows, macOS, and Linux

## Implementation Recommendations

1. **Start with user-global installation** as the primary scenario
2. **Add `--tool-path` equivalent** for CI/CD and custom installations
3. **Integrate with existing .NET tool infrastructure** rather than replacing it
4. **Support version pinning** for reproducible builds
5. **Provide clear upgrade/uninstall mechanisms**

## Next Steps

1. **Prototype the command interface** based on cargo/go patterns
2. **Test with real-world .NET tool scenarios**
3. **Evaluate integration with existing `dotnet tool` commands**
4. **Consider workspace/solution-level tool manifests**
5. **Design for future NativeAOT-first scenarios**

## Conclusion

The `dotnet install` command should follow the Go model more than Cargo - being flexible enough for both developer tooling and CI/CD scenarios while maintaining the simplicity and production-ready defaults that make these commands successful in other ecosystems.