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

_pr_os_icon_detect() {
  local file="$PR_OS_ICON_RELEASE_FILE" line id=''

  if [[ "$OSTYPE" == darwin* ]]; then
    _pr_os_icon_glyph=''
    return
  fi

  if [[ -r "$file" ]]; then
    local content
    content="$(<$file)"
    for line in "${(@f)content}"; do
      if [[ "$line" == ID=* ]]; then
        id="${line#ID=}"
        id="${id//[\"\']/}"
        break
      fi
    done
  fi

  case "$id" in
    arch|cachyos) _pr_os_icon_glyph='' ;;
    ubuntu)       _pr_os_icon_glyph='' ;;
    debian)       _pr_os_icon_glyph='' ;;
    fedora)       _pr_os_icon_glyph='' ;;
    alpine)       _pr_os_icon_glyph='' ;;
    nixos)        _pr_os_icon_glyph='' ;;
    opensuse*)    _pr_os_icon_glyph='' ;;
    gentoo)       _pr_os_icon_glyph='' ;;
    manjaro)      _pr_os_icon_glyph='' ;;
    endeavouros)  _pr_os_icon_glyph='' ;;
    centos)       _pr_os_icon_glyph='' ;;
    rhel)         _pr_os_icon_glyph='' ;;
    raspbian)     _pr_os_icon_glyph='' ;;
    linuxmint)    _pr_os_icon_glyph='' ;;
    pop)          _pr_os_icon_glyph='' ;;
    void)         _pr_os_icon_glyph='' ;;
    *)            _pr_os_icon_glyph='' ;;
  esac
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
