#! /bin/zsh

# Append, not prepend: anaconda3/bin ships its own python3, pip3, curl, openssl,
# sqlite3, jq and more, which would otherwise shadow the Homebrew and system tools.
# conda, jupyter and other Anaconda-only commands stay available.
export PATH="$PATH:/opt/homebrew/anaconda3/bin"
