# Custom Scripts Repository

A modular, portable dotfiles/scripts system for zsh that integrates seamlessly with oh-my-zsh. Organize your shell functions, aliases, and scripts by topic and easily set them up on new computers.

## Features

- **Modular Organization**: Scripts organized by topic (Laravel, Node, Git, etc.)
- **Non-Invasive**: Adds only one line to your `.zshrc`
- **Easy Installation**: Simple setup script for new computers
- **Portable**: All configurations version controlled
- **Extensible**: Easy to add new topics and scripts
- **Fast**: Only loads enabled topics

## Quick Start

### Installation on New Computer

1. Clone this repository:
```bash
git clone https://github.com/loganjensen/scripts.git ~/Documents/GitHub/scripts
cd ~/Documents/GitHub/scripts
```

2. Run the installer:
```bash
./install.sh
```

3. Reload your shell:
```bash
source ~/.zshrc
```

That's it! All your custom scripts are now available.

### Updating

To pull the latest changes:
```bash
cd ~/Documents/GitHub/scripts
./update.sh
```

## Directory Structure

```
scripts/
├── README.md              # This file
├── install.sh             # Initial setup script
├── update.sh              # Update script
├── loader.zsh             # Main loader (sourced by .zshrc)
├── .enabled_topics        # Controls which topics are loaded
├── .gitignore            # Git ignore rules
├── bin/                   # Standalone executable scripts
│   └── .gitkeep
├── shell/                 # General shell functions & aliases
│   ├── functions.zsh
│   └── aliases.zsh
├── laravel/              # Laravel-specific helpers
│   ├── functions.zsh
│   ├── aliases.zsh
│   └── README.md
├── node/                 # Node.js/npm/yarn helpers
│   ├── functions.zsh
│   ├── aliases.zsh
│   └── README.md
└── git/                  # Git helpers
    ├── functions.zsh
    ├── aliases.zsh
    └── README.md
```

## Available Topics

Each topic provides helper functions and aliases for specific development areas:

- **shell** - General-purpose shell utilities (mkcd, killport, navigation aliases)
- **laravel** - Laravel/PHP development (rmbld, artisan shortcuts, composer aliases)
- **node** - Node.js development (npm/yarn/pnpm/bun shortcuts, fresh installs)
- **git** - Git workflows (quick commits, branch cleanup, status shortcuts)

For details on what each topic provides, see its README:
- [Shell Topic](shell/README.md)
- [Laravel Topic](laravel/README.md)
- [Node Topic](node/README.md)
- [Git Topic](git/README.md)

## Enabling/Disabling Topics

Edit `.enabled_topics` to control which topics are loaded:

```bash
# Enabled topics - uncomment to enable
# Lines starting with # are comments

shell
laravel
node
git
```

Comment out topics you don't want to load. Changes take effect when you reload your shell (`source ~/.zshrc`).

## Adding New Scripts

### Adding a Function or Alias

1. Choose the appropriate topic directory (or create a new one)
2. Add to `functions.zsh` or `aliases.zsh` in that topic
3. Reload shell: `source ~/.zshrc`

Example - Adding a new Laravel function:
```bash
# Edit laravel/functions.zsh
laratest() {
  php artisan test "$@"
}
```

### Adding a Standalone Executable Script

1. Create script in `bin/` directory
2. Add shebang at the top (e.g., `#!/usr/bin/env bash`)
3. Make executable: `chmod +x bin/your-script`
4. Use from anywhere: `your-script`

Example:
```bash
cat > bin/hello << 'EOF'
#!/usr/bin/env bash
echo "Hello from custom script!"
EOF

chmod +x bin/hello
hello  # Run from anywhere
```

### Creating a New Topic

1. Create directory: `mkdir topic-name`
2. Add `.zsh` files: `touch topic-name/functions.zsh topic-name/aliases.zsh`
3. Add topic to `.enabled_topics`
4. Add README: `touch topic-name/README.md`
5. Reload shell

## How It Works

The installation script adds one line to your `~/.zshrc`:

```bash
[ -f "${HOME}/Documents/GitHub/scripts/loader.zsh" ] && source "${HOME}/Documents/GitHub/scripts/loader.zsh"
```

The `loader.zsh` script:
1. Adds `bin/` to your PATH
2. Reads `.enabled_topics` to see which topics to load
3. Loads all `.zsh` files from enabled topics
4. Makes all functions and aliases available in your shell

## Verification

After installation, verify everything works:

```bash
# Check if bin/ is in PATH
echo $PATH | grep scripts/bin

# Test a function (should be available)
type rmbld

# Test an alias
type a  # Should show: a is an alias for php artisan
```

## Migrating from Existing .zshrc

If you have custom functions in your `.zshrc` (like the original `rmbld()` function):

1. Copy them to the appropriate topic file
2. Remove them from `~/.zshrc`
3. Reload shell

They'll now be loaded from this repository instead.

## Backup and Safety

- The installer automatically backs up your `.zshrc` before making changes
- Backups are saved as `~/.zshrc.backup.YYYYMMDD_HHMMSS`
- You can always restore from a backup if needed

## Requirements

- macOS or Linux
- zsh shell
- oh-my-zsh (recommended but not required)
- git

## Troubleshooting

### Scripts not loading

1. Check if loader line is in `~/.zshrc`:
```bash
grep "loader.zsh" ~/.zshrc
```

2. Verify loader file exists:
```bash
ls -la ~/Documents/GitHub/scripts/loader.zsh
```

3. Check enabled topics:
```bash
cat ~/Documents/GitHub/scripts/.enabled_topics
```

### Function/alias not available

1. Check if its topic is enabled in `.enabled_topics`
2. Verify the function exists in the topic file
3. Reload shell: `source ~/.zshrc`

### Permission errors

Make sure scripts in `bin/` are executable:
```bash
chmod +x ~/Documents/GitHub/scripts/bin/*
```

## Contributing

This is a personal scripts repository, but feel free to fork it and customize for your own use!

## License

MIT License - Feel free to use and modify as needed.
