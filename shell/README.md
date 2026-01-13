# Shell Topic

General-purpose shell functions and aliases for everyday command-line tasks.

## Functions

### `mkcd <directory>`
Creates a directory and immediately changes into it.

**Usage:**
```bash
mkcd my-new-project
```

**Example:**
```bash
mkcd ~/projects/new-app
# Creates ~/projects/new-app and cd's into it
```

### `killport <port>`
Finds and kills the process running on a specific port.

**Usage:**
```bash
killport 3000
```

**Example:**
```bash
# Kill process running on port 8080
killport 8080
# ✓ Killed process on port 8080
```

## Aliases

### Navigation
- `..` - `cd ..` (go up one directory)
- `...` - `cd ../..` (go up two directories)
- `....` - `cd ../../..` (go up three directories)

### File Listing
- `ll` - `ls -lah` (detailed list with hidden files)
- `la` - `ls -A` (list all except . and ..)
- `l` - `ls -CF` (list in columns with indicators)

### Quick Access
- `g` - `git` (shortcut for git command)
- `zshconfig` - Opens `~/.zshrc` in your default editor

## Usage Examples

### Navigation Shortcuts
```bash
# Current path: ~/projects/app/src/components
..      # Now at: ~/projects/app/src
...     # Now at: ~/projects/app
....    # Now at: ~/projects
```

### Creating and Entering Directories
```bash
# Instead of:
mkdir -p ~/projects/new-site/src
cd ~/projects/new-site/src

# Use:
mkcd ~/projects/new-site/src
```

### Killing Processes by Port
```bash
# Server stuck on port 3000?
killport 3000

# Multiple ports
killport 8080
killport 8081
```

### File Listing
```bash
# Quick detailed view
ll

# See all files including hidden
la

# Compact view with file type indicators
l
```

## Dependencies

- Standard Unix utilities (ls, lsof)
- No additional dependencies required
