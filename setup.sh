#!/bin/bash

# Gemini iOS Skills Setup Script
# This script copies the Gemini CLI iOS development template to a target project

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Script directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TEMPLATE_DIR="$SCRIPT_DIR/template"

# Print banner
print_banner() {
    echo -e "${BLUE}"
    echo "╔══════════════════════════════════════════════════════════════╗"
    echo "║         Gemini iOS Skills Setup                              ║"
    echo "║         Swift/SwiftUI Development Template                   ║"
    echo "╚══════════════════════════════════════════════════════════════╝"
    echo -e "${NC}"
}

# Print usage
usage() {
    echo "Usage: $0 <target-project-path> [options]"
    echo ""
    echo "Options:"
    echo "  -i, --interactive    Interactive mode (prompt for customization)"
    echo "  -f, --force          Overwrite existing files without prompting"
    echo "  -n, --no-backup      Don't create backups of existing files"
    echo "  -h, --help           Show this help message"
    echo ""
    echo "Examples:"
    echo "  $0 /path/to/my-ios-project"
    echo "  $0 /path/to/my-ios-project --interactive"
    echo "  $0 /path/to/my-ios-project --force"
    exit 1
}

# Check if template directory exists
check_template() {
    if [ ! -d "$TEMPLATE_DIR" ]; then
        echo -e "${RED}Error: Template directory not found at $TEMPLATE_DIR${NC}"
        exit 1
    fi
}

# Validate target directory
validate_target() {
    local target="$1"

    if [ -z "$target" ]; then
        echo -e "${RED}Error: Target project path is required${NC}"
        usage
    fi

    if [ ! -d "$target" ]; then
        echo -e "${YELLOW}Target directory does not exist. Create it? (y/n)${NC}"
        read -r create_dir
        if [ "$create_dir" = "y" ] || [ "$create_dir" = "Y" ]; then
            mkdir -p "$target"
            echo -e "${GREEN}Created directory: $target${NC}"
        else
            echo -e "${RED}Aborted.${NC}"
            exit 1
        fi
    fi
}

# Backup existing file
backup_file() {
    local file="$1"
    local no_backup="$2"

    if [ -f "$file" ] && [ "$no_backup" != "true" ]; then
        local backup="${file}.backup.$(date +%Y%m%d_%H%M%S)"
        cp "$file" "$backup"
        echo -e "${YELLOW}Backed up: $file -> $backup${NC}"
    fi
}

# Copy template files
copy_templates() {
    local target="$1"
    local force="$2"
    local no_backup="$3"

    echo -e "${BLUE}Copying template files...${NC}"

    # Copy .gemini directory
    if [ -d "$target/.gemini" ] && [ "$force" != "true" ]; then
        echo -e "${YELLOW}Warning: .gemini directory already exists${NC}"
        echo "Overwrite? (y/n/merge)"
        read -r overwrite
        if [ "$overwrite" = "n" ] || [ "$overwrite" = "N" ]; then
            echo "Skipping .gemini directory"
        elif [ "$overwrite" = "merge" ]; then
            cp -rn "$TEMPLATE_DIR/.gemini/"* "$target/.gemini/" 2>/dev/null || true
            echo -e "${GREEN}Merged .gemini directory${NC}"
        else
            backup_file "$target/.gemini" "$no_backup"
            rm -rf "$target/.gemini"
            cp -r "$TEMPLATE_DIR/.gemini" "$target/"
            echo -e "${GREEN}Copied .gemini directory${NC}"
        fi
    else
        cp -r "$TEMPLATE_DIR/.gemini" "$target/"
        echo -e "${GREEN}Copied .gemini directory${NC}"
    fi

    # Copy GEMINI.md
    if [ -f "$target/GEMINI.md" ] && [ "$force" != "true" ]; then
        echo -e "${YELLOW}Warning: GEMINI.md already exists. Overwrite? (y/n)${NC}"
        read -r overwrite
        if [ "$overwrite" = "y" ] || [ "$overwrite" = "Y" ]; then
            backup_file "$target/GEMINI.md" "$no_backup"
            cp "$TEMPLATE_DIR/GEMINI.md" "$target/"
            echo -e "${GREEN}Copied GEMINI.md${NC}"
        fi
    else
        cp "$TEMPLATE_DIR/GEMINI.md" "$target/"
        echo -e "${GREEN}Copied GEMINI.md${NC}"
    fi

    # Copy docs directory
    if [ ! -d "$target/docs" ]; then
        cp -r "$TEMPLATE_DIR/docs" "$target/"
        echo -e "${GREEN}Copied docs directory${NC}"
    else
        echo -e "${YELLOW}docs directory already exists. Merge template files? (y/n)${NC}"
        read -r merge
        if [ "$merge" = "y" ] || [ "$merge" = "Y" ]; then
            cp -rn "$TEMPLATE_DIR/docs/"* "$target/docs/" 2>/dev/null || true
            echo -e "${GREEN}Merged docs directory${NC}"
        fi
    fi
}

# Make hooks executable
setup_hooks() {
    local target="$1"

    echo -e "${BLUE}Setting up hooks...${NC}"

    if [ -d "$target/.gemini/hooks" ]; then
        chmod +x "$target/.gemini/hooks/"*.sh 2>/dev/null || true
        echo -e "${GREEN}Made hook scripts executable${NC}"
    fi
}

# Update .gitignore
update_gitignore() {
    local target="$1"
    local gitignore="$target/.gitignore"

    echo -e "${BLUE}Updating .gitignore...${NC}"

    local entries=(
        ""
        "# Gemini CLI"
        ".gemini/settings.local.json"
        ".gemini/*.log"
    )

    if [ -f "$gitignore" ]; then
        # Check if Gemini CLI section already exists
        if ! grep -q "# Gemini CLI" "$gitignore"; then
            printf '%s\n' "${entries[@]}" >> "$gitignore"
            echo -e "${GREEN}Added Gemini CLI entries to .gitignore${NC}"
        else
            echo -e "${YELLOW}.gitignore already has Gemini CLI entries${NC}"
        fi
    else
        printf '%s\n' "${entries[@]}" > "$gitignore"
        echo -e "${GREEN}Created .gitignore with Gemini CLI entries${NC}"
    fi
}

# Interactive customization
interactive_setup() {
    local target="$1"

    echo -e "${BLUE}Interactive Setup${NC}"
    echo ""

    # Get project name
    echo "Enter your project name (e.g., MyAwesomeApp):"
    read -r project_name

    if [ -n "$project_name" ]; then
        # Update GEMINI.md
        if [ -f "$target/GEMINI.md" ]; then
            sed -i.bak "s/\[Your App Name\]/$project_name/g" "$target/GEMINI.md"
            sed -i.bak "s/\[AppName\]/$project_name/g" "$target/GEMINI.md"
            rm -f "$target/GEMINI.md.bak"
        fi

        # Update PRD.md
        if [ -f "$target/docs/PRD.md" ]; then
            sed -i.bak "s/\[App Name\]/$project_name/g" "$target/docs/PRD.md"
            rm -f "$target/docs/PRD.md.bak"
        fi

        # Update ARCHITECTURE.md
        if [ -f "$target/docs/ARCHITECTURE.md" ]; then
            sed -i.bak "s/\[App Name\]/$project_name/g" "$target/docs/ARCHITECTURE.md"
            rm -f "$target/docs/ARCHITECTURE.md.bak"
        fi

        echo -e "${GREEN}Updated project name to: $project_name${NC}"
    fi

    # Get iOS version
    echo ""
    echo "Minimum iOS version (default: 17.0):"
    read -r ios_version
    ios_version=${ios_version:-17.0}

    if [ -f "$target/GEMINI.md" ]; then
        sed -i.bak "s/iOS 17.0/iOS $ios_version/g" "$target/GEMINI.md"
        sed -i.bak "s/iOS 17+/iOS ${ios_version%.*}+/g" "$target/GEMINI.md"
        rm -f "$target/GEMINI.md.bak"
    fi

    echo -e "${GREEN}Set iOS deployment target to: $ios_version${NC}"
}

# Print summary
print_summary() {
    local target="$1"

    echo ""
    echo -e "${GREEN}╔══════════════════════════════════════════════════════════════╗${NC}"
    echo -e "${GREEN}║                    Setup Complete!                           ║${NC}"
    echo -e "${GREEN}╚══════════════════════════════════════════════════════════════╝${NC}"
    echo ""
    echo -e "Installed to: ${BLUE}$target${NC}"
    echo ""
    echo "What was installed:"
    echo "  ├── .gemini/"
    echo "  │   ├── skills/       (21 agent skills)"
    echo "  │   └── hooks/        (3 automation hooks)"
    echo "  ├── GEMINI.md         (Project context)"
    echo "  └── docs/"
    echo "      ├── PRD.md"
    echo "      ├── ARCHITECTURE.md"
    echo "      ├── ROADMAP.md"
    echo "      ├── specs/"
    echo "      └── tasks/"
    echo ""
    echo -e "${YELLOW}Next steps:${NC}"
    echo "  1. cd $target"
    echo "  2. Edit GEMINI.md with your project details"
    echo "  3. Update docs/PRD.md with your requirements"
    echo "  4. Run 'gemini' to start your Gemini CLI session"
    echo ""
    echo -e "${BLUE}Available skills:${NC}"
    echo "  Core: ios-testing, swiftui-components, code-analyzer"
    echo "  Expert: ios-architect, swift-reviewer, swiftui-specialist, ios-researcher"
    echo "  Dev: build, test, run-app, create-view, implement-feature, fix-build, refactor-view"
    echo "  Planning: create-prd, generate-spec, generate-tasks, plan-feature"
    echo "  Sandbox: sandbox-build, sandbox-review"
    echo "  Teaching: ios-mentor"
    echo ""
    echo -e "${BLUE}Manage skills:${NC}"
    echo "  gemini skills list"
    echo "  gemini skills enable <skill-name>"
    echo "  gemini skills disable <skill-name>"
    echo ""
}

# Main
main() {
    local target=""
    local interactive=false
    local force=false
    local no_backup=false

    # Parse arguments
    while [[ $# -gt 0 ]]; do
        case $1 in
            -i|--interactive)
                interactive=true
                shift
                ;;
            -f|--force)
                force=true
                shift
                ;;
            -n|--no-backup)
                no_backup=true
                shift
                ;;
            -h|--help)
                usage
                ;;
            *)
                if [ -z "$target" ]; then
                    target="$1"
                else
                    echo -e "${RED}Error: Unexpected argument: $1${NC}"
                    usage
                fi
                shift
                ;;
        esac
    done

    print_banner
    check_template
    validate_target "$target"

    # Convert to absolute path
    target="$(cd "$target" && pwd)"

    copy_templates "$target" "$force" "$no_backup"
    setup_hooks "$target"
    update_gitignore "$target"

    if [ "$interactive" = true ]; then
        interactive_setup "$target"
    fi

    print_summary "$target"
}

main "$@"
