#! /bin/zsh

set -euo pipefail

echo "> java installations"

export PATH="$HOME/.jenv/bin:$PATH"
jenv_root="$HOME/.jenv"
jvm_root="/Library/Java/JavaVirtualMachines"

if ! command -v jenv >/dev/null 2>&1; then
  echo "jenv not found"
  exit 1
fi

# vendor-alias:jdk-directory pairs installed by the Brewfile casks.
# Each JDK is reachable in jenv as "<vendor>-<major>" (e.g. corretto-21,
# temurin-21) and under jenv's own "<vendor>64-<full version>" name.
# Bare names such as "21" are intentionally not created: pick a vendor.
jdks=(
  temurin-17:temurin-17.jdk
  temurin-21:temurin-21.jdk
  temurin-25:temurin-25.jdk
  corretto-17:amazon-corretto-17.jdk
  corretto-21:amazon-corretto-21.jdk
  corretto-25:amazon-corretto-25.jdk
)

mkdir -p "$jenv_root/versions"

# Remove symlinks whose target no longer exists (e.g. after a cask upgrade).
for link in "$jenv_root"/versions/*(N@)
do
  if [ ! -e "$link" ]; then
    rm -f "$link"
  fi
done

for entry in "${jdks[@]}"
do
  alias_name="${entry%%:*}"
  java_home="$jvm_root/${entry#*:}/Contents/Home"

  if [ -d "$java_home" ]; then
    jenv add "$java_home"
    ln -sfn "$java_home" "$jenv_root/versions/$alias_name"
    touch "$jenv_root/$alias_name.time"
  else
    echo "skipping $alias_name (not installed: $java_home)"
  fi
done

jenv refresh-versions

# Remove legacy vendor-less aliases (17, 17.0, 17.0.18, 21, ...) recreated by
# `jenv add`; they would silently resolve to whichever vendor was added last.
for link in "$jenv_root"/versions/*(N@)
do
  if [[ "${link:t}" =~ '^[0-9]+(\.[0-9]+)*$' ]]; then
    rm -f "$link"
  fi
done

# Export JAVA_HOME per project and teach Gradle/Maven to follow jenv.
for plugin in export gradle maven
do
  jenv sh-enable-plugin "$plugin" >/dev/null
done

jenv_global_version=""

while IFS= read -r version_name
do
  case "$version_name" in
    corretto64-21.*)
      jenv_global_version="$version_name"
      break
      ;;
    corretto-21)
      if [ -z "$jenv_global_version" ]; then
        jenv_global_version="$version_name"
      fi
      ;;
  esac
done <<EOF2
$(jenv versions --bare)
EOF2

if [ -z "$jenv_global_version" ]; then
  echo "Unable to find an installed Corretto 21 runtime in jenv"
  exit 1
fi

jenv global "$jenv_global_version"
jenv rehash
