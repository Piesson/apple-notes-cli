# Apple Notes CLI

A command-line interface for managing Apple Notes on macOS with rich text styling support.

**Built for Claude Code integration** - Use AI to manage your Apple Notes through natural language commands.

## Features

- **CRUD Operations**: Create, Read, Update, Delete notes
- **Rich Text Styling**: Bold, italic, underline, colors, font sizes, highlights
- **Folder Management**: List, create folders, move notes between folders
- **Search**: Find notes by title or content
- **HTML Support**: Direct HTML input for advanced formatting
- **Claude Code Integration**: Configure via CLAUDE.md for AI-powered note management

## Requirements

- macOS (uses AppleScript)
- Bash shell
- Apple Notes app
- [Claude Code](https://claude.ai/code) (optional, for AI integration)

## Installation

### 1. Clone the repository

```bash
git clone https://github.com/YOUR_USERNAME/apple-notes-cli.git
cd apple-notes-cli
```

### 2. Make executable

```bash
chmod +x notes-cli
```

### 3. Add to PATH

Add this line to your `~/.zshrc` or `~/.bashrc`:

```bash
export PATH="$HOME/Desktop/apple-notes-cli:$PATH"
```

Then reload:

```bash
source ~/.zshrc
```

### 4. Grant permissions

On first run, macOS will ask for permission to control Notes app. Click "OK" to allow.

## Usage

### Basic Commands

```bash
# List all notes
notes-cli list

# List notes in a specific folder
notes-cli list --folder="Work"

# Get note content
notes-cli get "My Note"

# Get raw HTML content
notes-cli get "My Note" --html

# Create a note
notes-cli create "Title" "Content"

# Update a note (replaces content)
notes-cli update "Title" "New content"

# Append to a note
notes-cli append "Title" "Additional content"

# Delete a note
notes-cli delete "Title"

# Search notes
notes-cli search "keyword"
```

### Styling Options

```bash
# Bold text
notes-cli create "Important" "Read this!" --bold

# Colored text
notes-cli create "Alert" "Warning message" --color=red

# Multiple styles
notes-cli create "Styled Note" "Fancy text" \
    --bold \
    --italic \
    --color=blue \
    --size=18pt

# With highlight
notes-cli append "Note" "Highlighted!" --highlight=yellow

# Raw HTML
notes-cli create "HTML Note" --html="<b>Bold</b> and <i>italic</i>"
```

### Available Style Options

| Option | Description | Example |
|--------|-------------|---------|
| `--bold` | Bold text | `--bold` |
| `--italic` | Italic text | `--italic` |
| `--underline` | Underlined text | `--underline` |
| `--strike` | Strikethrough | `--strike` |
| `--color=COLOR` | Text color | `--color=red` or `--color=#FF0000` |
| `--size=SIZE` | Font size | `--size=18pt` |
| `--highlight=COLOR` | Background color | `--highlight=yellow` |
| `--html=HTML` | Raw HTML content | `--html="<b>test</b>"` |

### Supported Colors

Named colors: `red`, `green`, `blue`, `yellow`, `orange`, `purple`, `pink`, `black`, `white`, `gray`

Or use hex codes: `#FF0000`, `#00FF00`, etc.

### Folder Commands

```bash
# List all folders
notes-cli folders

# Create a folder
notes-cli create-folder "Projects"

# Create note in specific folder
notes-cli create "New Note" "Content" --folder="Projects"

# Move note to folder
notes-cli move "My Note" --to="Archive"
```

### Other Commands

```bash
# Show note metadata
notes-cli info "My Note"

# Count notes
notes-cli count
notes-cli count --folder="Work"

# Show help
notes-cli --help

# Show version
notes-cli --version
```

## Claude Code Integration

This CLI was designed for seamless integration with [Claude Code](https://claude.ai/code). Configure your `CLAUDE.md` file to enable AI-powered note management.

### Setup

Add the following to your global `~/.claude/CLAUDE.md` or project-specific `CLAUDE.md`:

```markdown
## Apple Notes CLI Integration

### Default Note Configuration
- **Primary Note**: `"to-do, watch-wait, later"` (or your preferred note title)
- When user asks about tasks, to-do, or note management, use this note

### Available Commands
- Read: `notes-cli get "note-title"`
- Append: `notes-cli append "note-title" "content" [--bold] [--color=red]`
- Update: `notes-cli update "note-title" "content"`
- Create: `notes-cli create "title" "content" [--folder="Folder"]`
- Delete: `notes-cli delete "title"`
- Search: `notes-cli search "keyword"`
- List: `notes-cli list [--folder="Folder"]`
```

### Example CLAUDE.md Configuration

```markdown
## Task Management (Apple Notes)

### Default To-Do Note
- **Note Title**: `"to-do, watch-wait, later"`
- Read current tasks: `notes-cli get "to-do, watch-wait, later"`
- Add new task: `notes-cli append "to-do, watch-wait, later" "- [ ] New task" --bold`
- When I say "할 일", "to-do", or ask about tasks, always use this note
```

### Usage with Claude Code

Once configured, you can use natural language:

- "Show me my to-do list" → Claude reads your configured note
- "Add 'Buy groceries' to my tasks" → Claude appends to your note
- "Create a new note called 'Meeting Notes' with today's agenda" → Claude creates a styled note
- "Search for notes about 'project'" → Claude searches your notes

## Limitations

- **Encrypted notes**: Cannot access password-protected notes
- **macOS only**: Requires AppleScript (macOS exclusive)
- **iCloud sync**: Changes may take time to sync across devices
- **Complex formatting**: Tables and images have limited support

## File Structure

```
apple-notes-cli/
├── notes-cli          # Main CLI executable
├── lib/
│   ├── core.sh       # AppleScript functions
│   ├── styling.sh    # HTML styling utilities
│   └── utils.sh      # Helper functions
├── README.md
└── .gitignore
```

## License

MIT License

## Contributing

Pull requests are welcome! For major changes, please open an issue first.
