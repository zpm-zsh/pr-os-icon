#!/usr/bin/env zsh

0="${${ZERO:-${0:#$ZSH_ARGZERO}}:-${(%):-%N}}"
0="${${(M)0:#/*}:-$PWD/$0}"

if (( $+functions[zpm] )); then
  zpm load zpm-zsh/colors
fi

: ${PR_OS_ICON_OVERRIDE:=}
: ${PR_OS_ICON_RELEASE_FILE:=/etc/os-release}

typeset -g pr_os_icon
typeset -g _pr_os_icon_key _pr_os_icon_glyph

# Sets REPLY to the glyph of a known distribution id; returns 1 for an unknown id.
_pr_os_icon_lookup() {
  case "$1" in
    arch|cachyos) REPLY='' ;;
    ubuntu)       REPLY='' ;;
    debian)       REPLY='' ;;
    fedora)       REPLY='' ;;
    alpine)       REPLY='' ;;
    nixos)        REPLY='' ;;
    opensuse*)    REPLY='' ;;
    gentoo)       REPLY='' ;;
    manjaro)      REPLY='' ;;
    endeavouros)  REPLY='' ;;
    centos)       REPLY='' ;;
    rhel)         REPLY='' ;;
    raspbian)     REPLY='' ;;
    linuxmint)    REPLY='' ;;
    pop)          REPLY='' ;;
    void)         REPLY='' ;;
    *)            return 1 ;;
  esac
  return 0
}

_pr_os_icon_detect() {
  local file="$PR_OS_ICON_RELEASE_FILE" line id='' like='' REPLY
  local tux=''

  if [[ "$OSTYPE" == darwin* ]]; then
    _pr_os_icon_glyph=''
    return
  fi

  [[ -r "$file" || "$file" != /etc/os-release ]] || file=/usr/lib/os-release

  if [[ -r "$file" ]]; then
    local content
    content="$(<$file)"
    for line in "${(@f)content}"; do
      if [[ "$line" == ID=* ]]; then
        id="${line#ID=}"
        id="${id//[\"\']/}"
      elif [[ "$line" == ID_LIKE=* ]]; then
        like="${line#ID_LIKE=}"
        like="${like//[\"\']/}"
      fi
    done
  fi

  _pr_os_icon_glyph=$tux
  local candidate
  for candidate in $id ${=like}; do
    if _pr_os_icon_lookup "$candidate"; then
      _pr_os_icon_glyph=$REPLY
      return
    fi
  done
}

_pr_os_icon() {
  local glyph

  if [[ -n "$PR_OS_ICON_OVERRIDE" ]]; then
    glyph="$PR_OS_ICON_OVERRIDE"
  else
    if [[ "$_pr_os_icon_key" != "$OSTYPE|$PR_OS_ICON_RELEASE_FILE" ]]; then
      _pr_os_icon_key="$OSTYPE|$PR_OS_ICON_RELEASE_FILE"
      _pr_os_icon_detect
    fi
    glyph="$_pr_os_icon_glyph"
  fi

  pr_os_icon=" %{${c[blue]}%}${glyph//\%/%%}%{${c[reset]}%}"
}

autoload -Uz add-zsh-hook
add-zsh-hook precmd _pr_os_icon
_pr_os_icon
