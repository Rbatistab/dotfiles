#!/bin/bash

###############################################################################
#                       Neovim and vim updates                                #
###############################################################################

###############################################################################
# Updates from local neovim and vim to dotfiles package and viceversa
#
# Neovim = NvChad v2.5 starter layout (~/.config/nvim/{init.lua,lua/}).
# Only the files below are synced; .git, LICENSE, README.md of the starter
# repo are left alone (rsync excludes are never deleted).
#
#   neovim_and_vim_diff               -> show what differs (no changes)
#   neovim_and_vim_package_to_local   -> backup local, then package -> local
#   neovim_and_vim_local_to_package   -> local -> package
#   backup_nvim                       -> copy ~/.config/nvim to ~/nvim_backup/
###############################################################################

PACKAGE_VIMRC_FILE="${DOTFILES_PACKAGE_DIR}/.vimrc"
LOCAL_VIMRC_FILE="${HOME}/.vimrc"
PACKAGE_IDEAVIMRC_FILE="${DOTFILES_PACKAGE_DIR}/.ideavimrc"
LOCAL_IDEAVIMRC_FILE="${HOME}/.ideavimrc"
PACKAGE_NVIM_DIR="${DOTFILES_PACKAGE_DIR}/.config/nvim"
LOCAL_NVIM_DIR="${HOME}/.config/nvim"
NVIM_BACKUP_DIR="${HOME}/nvim_backup"

# What gets synced inside the nvim dir (everything else is ignored)
NVIM_RSYNC_FILTER=(
  '--include=/init.lua'
  '--include=/.stylua.toml'
  '--include=/lazy-lock.json'
  '--include=/lua/***'
  '--exclude=*'
)

_nvim_sync_dir() { # $1 = src, $2 = dst, $3.. = extra rsync flags
  local src="$1" dst="$2"
  shift 2
  mkdir -p "${dst}"
  rsync -a --delete "${NVIM_RSYNC_FILTER[@]}" "$@" "${src}/" "${dst}/"
}

_nvim_copy_file() { # $1 = src, $2 = dst
  if [[ -f "$1" ]]; then
    echo "Copying '$1' -> '$2'"
    cp "$1" "$2"
  else
    echo "Skipping '$1' (not found)"
  fi
}

backup_nvim() {
  local dst="${NVIM_BACKUP_DIR}/$(date +%Y%m%d_%H%M%S)"
  echo "Backing up '${LOCAL_NVIM_DIR}' to '${dst}'..."
  mkdir -p "${dst}"
  rsync -a "${LOCAL_NVIM_DIR}/" "${dst}/"
}

neovim_and_vim_diff() {
  echo "== vim files (package vs local) =="
  diff -q "${PACKAGE_VIMRC_FILE}" "${LOCAL_VIMRC_FILE}"
  diff -q "${PACKAGE_IDEAVIMRC_FILE}" "${LOCAL_IDEAVIMRC_FILE}"

  echo "== nvim: changes package -> local would make =="
  _nvim_sync_dir "${PACKAGE_NVIM_DIR}" "${LOCAL_NVIM_DIR}" --dry-run --itemize-changes

  echo "== nvim: full diff (package vs local) =="
  diff -ru \
    --exclude=.git --exclude=LICENSE --exclude=README.md \
    --exclude=nvchad-custom --exclude=old-config \
    "${PACKAGE_NVIM_DIR}" "${LOCAL_NVIM_DIR}"
  return 0
}

neovim_and_vim_package_to_local() {
  _nvim_copy_file "${PACKAGE_VIMRC_FILE}" "${LOCAL_VIMRC_FILE}"
  _nvim_copy_file "${PACKAGE_IDEAVIMRC_FILE}" "${LOCAL_IDEAVIMRC_FILE}"

  backup_nvim
  echo "Copying nvim files from package to local..."
  _nvim_sync_dir "${PACKAGE_NVIM_DIR}" "${LOCAL_NVIM_DIR}"
  echo "Done! Open nvim, then run :Lazy sync, :MasonInstallAll, :TSInstallAll"
}

neovim_and_vim_local_to_package() {
  _nvim_copy_file "${LOCAL_VIMRC_FILE}" "${PACKAGE_VIMRC_FILE}"
  _nvim_copy_file "${LOCAL_IDEAVIMRC_FILE}" "${PACKAGE_IDEAVIMRC_FILE}"

  echo "Copying nvim files from local to package..."
  _nvim_sync_dir "${LOCAL_NVIM_DIR}" "${PACKAGE_NVIM_DIR}"
  echo "Done!"
}
