# Laravel Topic

Laravel-specific helper functions and aliases for streamlining common development tasks.

## Functions

### `rmbld()`
Removes the `public/build` directory in a Laravel project.

**Usage:**
```bash
rmbld
```

**Example:**
```bash
cd ~/my-laravel-project
rmbld
# ✓ Deleted public/build
```

### `larafresh()`
Clears all Laravel caches (optimize, config, route, view).

**Usage:**
```bash
larafresh
```

### `laramigrate()`
Runs `php artisan migrate:fresh --seed` to reset and seed the database.

**Usage:**
```bash
laramigrate
```

**Warning:** This will drop all tables and re-run migrations!

## Aliases

### Artisan Shortcuts
- `a` / `pa` - `php artisan`
- `at` - `php artisan tinker`
- `am` - `php artisan migrate`
- `amf` - `php artisan migrate:fresh --seed`
- `amr` - `php artisan migrate:rollback`
- `amc` - `php artisan make:controller`
- `amm` - `php artisan make:model`
- `amig` - `php artisan make:migration`

### Laravel Sail Shortcuts
- `sail` - `./vendor/bin/sail`
- `sailup` - `./vendor/bin/sail up -d`
- `saildown` - `./vendor/bin/sail down`

### Composer Shortcuts
- `cda` - `composer dump-autoload`
- `cu` - `composer update`
- `ci` - `composer install`

## Dependencies

- PHP and Laravel must be installed
- For Sail shortcuts, Laravel Sail must be installed in your project
