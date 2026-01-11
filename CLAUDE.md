# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

HarmonyOS/OpenHarmony mobile application using ArkUI declarative UI framework. Target SDK: 5.1.0(18).

## Build Commands

```bash
# Build debug version
hvigor assemble debug

# Build release version (with obfuscation)
hvigor assemble release

# Clean build artifacts
hvigor clean
```

Note: DevEco Studio is the primary IDE. Most builds happen through the IDE rather than command line.

## Test Commands

```bash
# Run unit tests
hvigor test

# Unit tests location: entry/src/test/
# Device/UI tests location: entry/src/ohosTest/
```

Testing framework: `@ohos/hypium` with BDD-style describe/it/expect API.

## Architecture

### Entry Points
- **EntryAbility** (`entry/src/main/ets/entryability/EntryAbility.ets`): App lifecycle management, implements UIAbility
- **Main Page** (`entry/src/main/ets/pages/Index.ets`): Primary UI component using @Entry @Component decorators

### Key Configuration Files
- `build-profile.json5`: SDK version, build modes, signing configs
- `oh-package.json5`: Dependencies (root and entry module)
- `entry/src/main/module.json5`: Module manifest - abilities, pages, permissions
- `code-linter.json5`: ETS linting with performance and TypeScript rules

### Resource Structure
- `AppScope/resources/`: App-level resources (icons, app name)
- `entry/src/main/resources/base/`: Default resources (colors, strings, media)
- `entry/src/main/resources/dark/`: Dark mode overrides

## Code Style

- Language: ArkTS/ETS (TypeScript variant for HarmonyOS)
- Column limit: 120 characters
- Indentation: 4 spaces
- Linting: `plugin:@performance/recommended` and `plugin:@typescript-eslint/recommended`

## Framework Imports

```typescript
import { UIAbility, AbilityConstant, Want } from '@kit.AbilityKit';
import { hilog } from '@kit.PerformanceAnalysisKit';
import { window } from '@kit.ArkUI';
```

## Device Targets

Configured for: phone, tablet, 2in1, wearable
