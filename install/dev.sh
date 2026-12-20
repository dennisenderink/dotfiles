#!/usr/bin/env bash

# PHP extensions
pecl install memcached
pecl install imagick
pecl install xdebug

# Composer
curl -sS https://getcomposer.org/installer | php
mv composer.phar /usr/local/bin/composer

# Symfony
curl -sS https://get.symfony.com/cli/installer | bash
mv /Users/$(whoami)/.symfony/bin/symfony /usr/local/bin/symfony

# Node using nvm
curl -o- https://raw.githubusercontent.com/creationix/nvm/v0.33.8/install.sh | bash

# Ruby gems
gem install bundler
gem install -n /usr/local/bin jekyll

mkdir $HOME/Sites

git lfs install
