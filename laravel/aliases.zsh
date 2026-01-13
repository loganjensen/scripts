#!/usr/bin/env zsh
# laravel/aliases.zsh - Laravel Artisan command shortcuts

# Artisan shortcuts
alias a="php artisan"
alias pa="php artisan"
alias at="php artisan tinker"
alias am="php artisan migrate"
alias amf="php artisan migrate:fresh --seed"
alias amr="php artisan migrate:rollback"
alias amc="php artisan make:controller"
alias amm="php artisan make:model"
alias amig="php artisan make:migration"

# Laravel Sail shortcuts (if using Sail)
alias sail="./vendor/bin/sail"
alias sailup="./vendor/bin/sail up -d"
alias saildown="./vendor/bin/sail down"

# Composer shortcuts for Laravel
alias cda="composer dump-autoload"
alias cu="composer update"
alias ci="composer install"
