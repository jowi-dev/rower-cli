# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is an Elixir CLI application for a rower navigation system. The goal is to build a CLI tool that prompts for commands to move a rower around a 2D plane.

**Core Requirements:**
- Move forward
- Turn left
- Turn right
- Start position at (0, 0)
- Support moving backward (extra feature)

## Common Commands

### Development
```bash
# Fetch dependencies
mix deps.get

# Run the application
mix run

# Run in interactive mode
iex -S mix
```

### Testing
```bash
# Run all tests
mix test

# Run a specific test file
mix test test/app_test.exs

# Run tests with coverage
mix test --cover

# Run a specific test by line number
mix test test/app_test.exs:5
```

### Code Quality
```bash
# Format code
mix format

# Check if code is formatted
mix format --check-formatted

# Compile the project
mix compile

# Clean build artifacts
mix clean
```

## Architecture

**Current State:** The application is scaffolded but not yet implemented. It currently contains only a placeholder `App` module with a hello world function.

**Implementation Approach:**

The CLI tool should manage:
1. **State Management**: Track the rower's position (x, y coordinates) and direction (N, E, S, W)
2. **Command Processing**: Parse and execute user commands from CLI input
3. **Movement Logic**:
   - Forward/backward movement updates coordinates based on current direction
   - Left/right turns rotate direction (N→W→S→E→N for left, N→E→S→W→N for right)
4. **CLI Loop**: Continuously prompt for commands until exit

Recommended module structure:
- `App.Rower` - State struct holding position and direction
- `App.CLI` - Command loop and user interaction
- `App.Commands` - Command parsing and validation
- `App.Movement` - Movement calculations and direction logic

## Project Configuration

- **App name**: `:shopify_takehome`
- **Elixir version**: ~> 1.19
- **Test framework**: ExUnit
- **No external dependencies** currently configured
