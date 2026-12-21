#!/bin/sh
set -eu
cd "$(dirname "$0")"
if [ -d "/opt/homebrew/opt/ruby@3.3/bin" ]; then
  export PATH="/opt/homebrew/opt/ruby@3.3/bin:$PATH"
fi
bundle exec jekyll serve --livereload --baseurl ""
