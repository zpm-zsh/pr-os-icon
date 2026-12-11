#!/usr/bin/env zsh
source "${PROMPT_BUILDER:?set PROMPT_BUILDER to a zpm-zsh/prompt-builder checkout}/ci/harness.zsh"

local tmp="$(mktemp -d)"
trap 'command rm -rf "$tmp"' EXIT

typeset -g OSTYPE=linux-gnu
PR_OS_ICON_RELEASE_FILE="$tmp/os-release"
print -rl -- 'NAME="Arch Linux"' 'ID=arch' > "$PR_OS_ICON_RELEASE_FILE"

load_plugin colors
load_plugin pr-os-icon

assert_eq ' ' "$(plain "$pr_os_icon")" 'arch logo'

typeset -A expect=(
  cachyos   ubuntu   debian   fedora 
  alpine   nixos   opensuse-tumbleweed   opensuse-leap 
  gentoo   manjaro   endeavouros   centos 
  rhel   raspbian   linuxmint   pop 
  void   mystery 
)
local id n=0
for id in ${(k)expect}; do
  (( n++ ))
  PR_OS_ICON_RELEASE_FILE="$tmp/rel$n"
  print -rl -- 'NAME=x' "ID=$id" > "$PR_OS_ICON_RELEASE_FILE"
  run_hooks
  assert_eq " $expect[$id]" "$(plain "$pr_os_icon")" "logo for $id"
done

PR_OS_ICON_RELEASE_FILE="$tmp/quoted"
print -r -- 'ID="ubuntu"' > "$PR_OS_ICON_RELEASE_FILE"
run_hooks
assert_eq ' ' "$(plain "$pr_os_icon")" 'quoted ID'

PR_OS_ICON_RELEASE_FILE="$tmp/missing"
run_hooks
assert_eq ' ' "$(plain "$pr_os_icon")" 'missing file falls back to tux'

PR_OS_ICON_RELEASE_FILE="$tmp/rel1"
OSTYPE=darwin24.0
run_hooks
assert_eq ' ' "$(plain "$pr_os_icon")" 'macOS shows apple'
OSTYPE=linux-gnu

PR_OS_ICON_OVERRIDE='X'
run_hooks
assert_eq ' X' "$(plain "$pr_os_icon")" 'PR_OS_ICON_OVERRIDE set after load is used'

PR_OS_ICON_OVERRIDE=
PR_OS_ICON_RELEASE_FILE="$tmp/like"
print -rl -- 'ID=garuda' 'ID_LIKE="arch"' >| "$PR_OS_ICON_RELEASE_FILE"
run_hooks
assert_eq " $expect[cachyos]" "$(plain "$pr_os_icon")" 'ID_LIKE=arch for an unknown ID'
PR_OS_ICON_RELEASE_FILE="$tmp/like2"
print -rl -- 'ID=zorin' 'ID_LIKE="mystery ubuntu debian"' >| "$PR_OS_ICON_RELEASE_FILE"
run_hooks
assert_eq " $expect[ubuntu]" "$(plain "$pr_os_icon")" 'first known word of ID_LIKE wins'

PR_OS_ICON_OVERRIDE='%'
run_hooks
assert_eq 0 "$(plain "$pr_os_icon" | grep -c '%{')" 'a literal % does not open a prompt escape'
assert_match '%' "$(plain "$pr_os_icon")" 'a literal % in the override is shown'

harness_finish
