# Git Topic

Git helper functions and aliases for streamlining version control workflows.

Note: Some aliases may overlap with oh-my-zsh's git plugin. The custom aliases will take precedence.

## Functions

### `gitclean()`
Deletes all merged local branches except main/master.

**Usage:**
```bash
gitclean
```

**Warning:** Only deletes branches that have been merged.

### `gitc <message>`
Quick commit - stages all changes and commits with a message.

**Usage:**
```bash
gitc "Fix bug in login page"
```

### `gitcp <message>`
Quick commit and push - stages all changes, commits, and pushes to remote.

**Usage:**
```bash
gitcp "Add new feature"
```

### `gitundo()`
Undoes the last commit but keeps the changes staged.

**Usage:**
```bash
gitundo
```

## Aliases

### Basic Commands
- `gs` - `git status`
- `ga` - `git add`
- `gaa` - `git add .`
- `gc` - `git commit`
- `gcm` - `git commit -m`
- `gp` - `git push`
- `gl` - `git pull`
- `gf` - `git fetch`

### Branching
- `gb` - `git branch`
- `gba` - `git branch -a` (show all branches)
- `gco` - `git checkout`
- `gcob` - `git checkout -b` (create and checkout new branch)

### Viewing Changes
- `gd` - `git diff`
- `gds` - `git diff --staged`
- `glog` - `git log --oneline --decorate --graph`
- `glogall` - `git log --oneline --decorate --graph --all`

### Stashing
- `gst` - `git stash`
- `gstp` - `git stash pop`
- `gstl` - `git stash list`

### Remote
- `grom` - `git remote -v`
- `gpom` - `git push origin main`
- `gplom` - `git pull origin main`

### Undo/Reset (use with caution)
- `grh` - `git reset --hard`
- `grhh` - `git reset --hard HEAD`

## Dependencies

- Git must be installed
