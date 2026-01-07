#!/bin/bash
# utils.sh - Utility functions for Apple Notes CLI

# Colors for terminal output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[0;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Print error message
error() {
    echo -e "${RED}Error:${NC} $1" >&2
}

# Print success message
success() {
    echo -e "${GREEN}Success:${NC} $1"
}

# Print info message
info() {
    echo -e "${BLUE}Info:${NC} $1"
}

# Print warning message
warn() {
    echo -e "${YELLOW}Warning:${NC} $1"
}

# Escape special characters for AppleScript
escape_for_applescript() {
    local text="$1"
    # Escape backslashes first, then quotes
    text="${text//\\/\\\\}"
    text="${text//\"/\\\"}"
    echo "$text"
}

# Escape special characters for HTML
escape_for_html() {
    local text="$1"
    text="${text//&/&amp;}"
    text="${text//</&lt;}"
    text="${text//>/&gt;}"
    text="${text//\"/&quot;}"
    echo "$text"
}

# Check if Notes app is running
is_notes_running() {
    pgrep -x "Notes" > /dev/null
}

# Validate note title (not empty)
validate_title() {
    local title="$1"
    if [[ -z "$title" ]]; then
        error "Note title cannot be empty"
        return 1
    fi
    return 0
}

# Strip HTML tags from text
strip_html() {
    local text="$1"
    echo "$text" | sed 's/<[^>]*>//g'
}

# Print help for a command
print_command_help() {
    local cmd="$1"
    case "$cmd" in
        list)
            echo "Usage: notes-cli list [--folder=\"Folder Name\"]"
            echo "List all notes or notes in a specific folder"
            ;;
        get)
            echo "Usage: notes-cli get \"Note Title\" [--html]"
            echo "Get the content of a note"
            echo "  --html    Show raw HTML instead of plain text"
            ;;
        create)
            echo "Usage: notes-cli create \"Title\" \"Content\" [options]"
            echo "Create a new note with optional styling"
            echo "  --bold         Make text bold"
            echo "  --italic       Make text italic"
            echo "  --underline    Underline text"
            echo "  --color=COLOR  Set text color (e.g., red, blue, #FF0000)"
            echo "  --size=SIZE    Set font size (e.g., 14pt, 18pt)"
            echo "  --highlight=COLOR  Set background highlight color"
            echo "  --html=HTML    Use raw HTML for content"
            echo "  --folder=NAME  Create in specific folder"
            ;;
        update)
            echo "Usage: notes-cli update \"Title\" \"New Content\" [options]"
            echo "Replace the content of an existing note"
            ;;
        append)
            echo "Usage: notes-cli append \"Title\" \"Additional Content\" [options]"
            echo "Append content to an existing note"
            ;;
        delete)
            echo "Usage: notes-cli delete \"Title\""
            echo "Delete a note (moves to Recently Deleted)"
            ;;
        search)
            echo "Usage: notes-cli search \"Query\""
            echo "Search for notes by title or content"
            ;;
        folders)
            echo "Usage: notes-cli folders"
            echo "List all folders"
            ;;
        *)
            echo "Unknown command: $cmd"
            ;;
    esac
}
