# Gemini iOS Skills

A comprehensive Gemini CLI skill template for iOS/Swift/SwiftUI development. This repository provides a complete setup for PRD-driven development workflows and optimized patterns for Swift development.

## Quick Start

```bash
# Clone this repository
git clone https://github.com/duboc/gemini-ios-skills.git

# Run setup script to copy templates to your iOS project
./setup.sh /path/to/your-ios-project

# Or use interactive mode for customization
./setup.sh /path/to/your-ios-project --interactive
```

## What's Included

### Agent Skills (21 Total)

#### Core Skills (3)
| Skill | Description |
|-------|-------------|
| `ios-testing` | Testing expert for XCTest and Swift Testing |
| `swiftui-components` | Component patterns and best practices |
| `code-analyzer` | Read-only code analysis and review |

#### Expert Skills (4)
| Skill | Description |
|-------|-------------|
| `ios-architect` | Architecture expert for system design |
| `swift-reviewer` | Code reviewer for Swift/SwiftUI quality |
| `swiftui-specialist` | SwiftUI expert for complex UI |
| `ios-researcher` | Research iOS APIs and best practices |

#### Development Skills (7)
| Skill | Description |
|-------|-------------|
| `build` | Build iOS project with xcodebuild |
| `test` | Run unit and UI tests |
| `run-app` | Build and launch app on simulator |
| `create-view` | Create new SwiftUI view with ViewModel |
| `implement-feature` | Implement feature from spec |
| `fix-build` | Diagnose and fix build errors |
| `refactor-view` | Extract and refactor SwiftUI views |

#### Planning Skills (4)
| Skill | Description |
|-------|-------------|
| `create-prd` | Create Product Requirements Document |
| `generate-spec` | Generate feature specification from PRD |
| `generate-tasks` | Break down feature into tasks |
| `plan-feature` | Create implementation plan |

#### Sandbox Skills (2)
| Skill | Description |
|-------|-------------|
| `sandbox-build` | Build/test in read-only mode |
| `sandbox-review` | Review code in sandbox mode |

#### Teaching Skills (1)
| Skill | Description |
|-------|-------------|
| `ios-mentor` | Teaching-focused guidance with explanations |

### Automation Hooks (3)
- **session-start.sh** - Environment check on session start
- **post-swift-edit.sh** - Run SwiftLint after Swift file edits
- **file-protection.sh** - Protect sensitive files from edits

### PRD Workflow Templates
- `docs/PRD.md` - Product Requirements Document
- `docs/ARCHITECTURE.md` - Architecture documentation
- `docs/ROADMAP.md` - Development roadmap
- `docs/specs/` - Feature specifications
- `docs/tasks/` - Task breakdowns

## Setup Script Options

```bash
./setup.sh <target-path> [options]

Options:
  -i, --interactive    Prompt for project customization
  -f, --force          Overwrite existing files
  -n, --no-backup      Don't backup existing files
  -h, --help           Show help message
```

## Template Structure

```
template/
├── .gemini/
│   ├── skills/             # 21 agent skills
│   │   ├── ios-testing/
│   │   ├── swiftui-components/
│   │   ├── code-analyzer/
│   │   ├── ios-architect/
│   │   ├── swift-reviewer/
│   │   ├── swiftui-specialist/
│   │   ├── ios-researcher/
│   │   ├── build/
│   │   ├── test/
│   │   ├── run-app/
│   │   ├── create-view/
│   │   ├── implement-feature/
│   │   ├── create-prd/
│   │   ├── generate-spec/
│   │   ├── generate-tasks/
│   │   ├── plan-feature/
│   │   ├── fix-build/
│   │   ├── refactor-view/
│   │   ├── sandbox-build/
│   │   ├── sandbox-review/
│   │   └── ios-mentor/
│   └── hooks/              # Automation hooks
├── GEMINI.md               # Project context
└── docs/
    ├── PRD.md
    ├── ARCHITECTURE.md
    ├── ROADMAP.md
    ├── specs/
    └── tasks/
```

## Requirements

- **Gemini CLI** - [Install here](https://github.com/google-gemini/gemini-cli)
- **Xcode** - For iOS development
- **Node.js** - Optional, for tooling

### Optional
- SwiftLint - For linting hooks
- swift-format - For formatting hooks

## Usage Workflow

### 1. Setup Your Project
```bash
./setup.sh /path/to/MyApp --interactive
cd /path/to/MyApp
```

### 2. Define Requirements
Edit `docs/PRD.md` with your product requirements, or ask Gemini:
```
Create a PRD for my todo app
```

### 3. Generate Feature Specs
```
Generate a specification for the authentication feature
```

### 4. Plan Implementation
```
Plan the implementation for authentication
```

### 5. Implement Features
```
Implement the authentication feature
```

### 6. Build & Test
```
Build the project
Run the tests
```

## Skill Discovery

Gemini CLI automatically discovers skills from `.gemini/skills/`. When you ask Gemini to help with a task, it will:

1. Match your request to relevant skills
2. Ask for confirmation to activate the skill
3. Load the skill's instructions and resources
4. Execute the task with specialized guidance

### Example Interactions

```
# Gemini will activate the create-view skill
"Create a new ProfileView with a ViewModel"

# Gemini will activate the ios-testing skill
"Help me write tests for the LoginViewModel"

# Gemini will activate the ios-architect skill
"Review the architecture of my feature module"

# Gemini will activate the ios-mentor skill
"Explain how @Observable works and when to use it"
```

## Managing Skills

### List Skills
```bash
gemini skills list
```

### Enable/Disable Skills
```bash
gemini skills enable ios-testing
gemini skills disable ios-testing
```

### Link Skills from Another Location
```bash
gemini skills link /path/to/my-skills --scope workspace
```

## License

MIT

## Contributing

Contributions welcome! Please feel free to submit issues and pull requests.
