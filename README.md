# My configs:

### First:

* Clone this package to: `~/project_space/dotfiles` (unless you want to modify the dir paths for the scripts)
* Create file `~/.private-env` and add `SSH_KEY`:
```
export SSH_KEY=`<my-ssh-key>`
```

### Don't forget to do this(will mess the scripts and aliases if you do):

```
export MY_SCRIPTS_DIR="${HOME}/scripts"
export DOTFILES_PACKAGE_DIR="${HOME}/project_space/dotfiles"
```

### Zsh

#### Copy all the zsh files from local to package and viceversa?


```
source_zsh_updates # source the zsh updates scripts if already in local
source ${DOTFILES_PACKAGE_DIR}/scripts/zsh_updates.sh # source the same but from package
```
* `backup_zsh`: Backup zsh config to `~/zsh-backup/`
* `zsh_package_to_local`: Copy(override) files from package to local
* `zsh_local_to_package`: Copy(override) files from local to package
* `clean_zsh_backups`: Clean `~/zsh-backup`

Also create `zshrc/noGit/foo/Config` dirs to have anything that you could use local but don't want in a public package

### Neovim

#### Neovim / NvChad (v2.5) and vim

Install [NvChad v2.5](https://nvchad.com/docs/quickstart/install) (needs nvim >= 0.11). Package config lives in `.config/nvim/` and mirrors `~/.config/nvim/`. Only `init.lua`, `.stylua.toml`, `lazy-lock.json` and `lua/` are synced.

```
source_neovim_and_vim_updates # source the updates script if already in local
source ${DOTFILES_PACKAGE_DIR}/scripts/neovim_and_vim_updates.sh # source the same but from package
```
* `neovim_and_vim_diff`: Show differences, changes nothing
* `neovim_and_vim_package_to_local`: Backup `~/.config/nvim` to `~/nvim_backup/`, then copy(override) package to local
* `neovim_and_vim_local_to_package`: Copy(override) files from local to package
* `backup_nvim`: Backup `~/.config/nvim` only

After `package_to_local`, open nvim and run `:Lazy sync`, `:MasonInstallAll`, `:TSInstallAll`.

#### Scripts from package config to local?

```
source_scripts_updates # source the script updates scripts if already in local
source ${DOTFILES_PACKAGE_DIR}/scripts/scripts_updates.sh # source the same but from package
```
* `scripts_package_to_local`: Copy(override) files from package to local
* `scripts_local_to_package`: Copy(override) files from local to package


## vimrc
[TBD]

## tmux

1. Copy file `.tmux.conf` to HOME

Check these if you see any trouble:
* https://github.com/romkatv/powerlevel10k/issues/1656
* https://github.com/tmux/tmux/wiki/Installing
