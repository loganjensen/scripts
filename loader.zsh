#!/usr/bin/env zsh
# loader.zsh - Main loader script for custom shell scripts
# This file is sourced by ~/.zshrc to load all enabled topics

# Set up environment
SCRIPTS_DIR="${HOME}/Documents/GitHub/scripts"
ENABLED_TOPICS_FILE="${SCRIPTS_DIR}/.enabled_topics"

# Add bin/ directory to PATH if it exists
if [[ -d "${SCRIPTS_DIR}/bin" ]]; then
  export PATH="${SCRIPTS_DIR}/bin:${PATH}"
fi

# Determine which topics to load
topics=()
if [[ -f "${ENABLED_TOPICS_FILE}" ]]; then
  # Read enabled topics from file (skip comments and empty lines)
  while IFS= read -r line; do
    # Skip comments and empty lines
    if [[ -n "${line}" && "${line}" != \#* ]]; then
      topics+=("${line}")
    fi
  done < "${ENABLED_TOPICS_FILE}"
else
  # If no config file exists, load all topics by default
  for dir in "${SCRIPTS_DIR}"/*; do
    if [[ -d "${dir}" && "$(basename "${dir}")" != "bin" && "$(basename "${dir}")" != .* ]]; then
      topics+=("$(basename "${dir}")")
    fi
  done
fi

# Load path.zsh files first (for PATH setup)
for topic in "${topics[@]}"; do
  topic_path_file="${SCRIPTS_DIR}/${topic}/path.zsh"
  if [[ -f "${topic_path_file}" ]]; then
    source "${topic_path_file}"
  fi
done

# Load all other .zsh files from enabled topics
for topic in "${topics[@]}"; do
  topic_dir="${SCRIPTS_DIR}/${topic}"
  if [[ -d "${topic_dir}" ]]; then
    for script in "${topic_dir}"/*.zsh; do
      # Check if file exists and is not path.zsh (already loaded)
      if [[ -f "${script}" && "$(basename "${script}")" != "path.zsh" ]]; then
        source "${script}"
      fi
    done
  fi
done
