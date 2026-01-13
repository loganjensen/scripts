#!/usr/bin/env zsh
# laravel/functions.zsh - Laravel-specific helper functions

# Remove Laravel's public/build directory
rmbld() {
  if [ -d "public/build" ]; then
    rm -rf public/build
    echo "✓ Deleted public/build"
  else
    echo "No public/build folder found in current directory"
  fi
}

# Clear all Laravel caches
larafresh() {
  php artisan optimize:clear
  php artisan config:clear
  php artisan route:clear
  php artisan view:clear
  echo "✓ Laravel cache cleared"
}

# Run Laravel migrations with fresh seed
laramigrate() {
  php artisan migrate:fresh --seed
}
