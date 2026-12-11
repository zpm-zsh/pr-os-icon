# pr-os-icon

Prompt segment for zsh that shows the operating system logo (Nerd Font glyph).

The ID from `/etc/os-release` is read once (no fork) and cached; macOS is detected by `$OSTYPE`. Unknown systems get the tux.

```sh
PROMPT='$pr_os_icon ...REST OF PROMPT'
```

## Settings

Set these before the prompt is drawn; they are read on every prompt.

| Variable | Default | Description |
|---|---|---|
| `PR_OS_ICON_OVERRIDE` | empty | Text or glyph shown instead of the detected logo. Empty means auto-detect |
| `PR_OS_ICON_RELEASE_FILE` | `/etc/os-release` | File to read ID and ID_LIKE from; falls back to `/usr/lib/os-release` when unreadable. Unknown IDs use the first known word of ID_LIKE. |

## Glyphs

Requires a [Nerd Font](https://www.nerdfonts.com/). Codepoints (nf-linux-*):

| OS | Glyph name | Codepoint |
|---|---|---|
| arch | archlinux (also cachyos) | U+F303 |
| ubuntu | ubuntu | U+F31B |
| debian | debian | U+F306 |
| fedora | fedora | U+F30A |
| alpine | alpine | U+F300 |
| nixos | nixos | U+F313 |
| opensuse | opensuse (opensuse*) | U+F314 |
| gentoo | gentoo | U+F30D |
| manjaro | manjaro | U+F312 |
| endeavouros | endeavour | U+F322 |
| centos | centos | U+F304 |
| rhel | redhat | U+F316 |
| raspbian | raspberry_pi | U+F315 |
| linuxmint | linuxmint | U+F30E |
| pop | pop_os | U+F32A |
| void | void | U+F32E |
| apple | apple (macOS) | U+F302 |
| tux | tux (fallback) | U+F31A |

## Prerequisites

Depends on [zsh-colors](https://github.com/zpm-zsh/colors). With zpm it is loaded automatically.

## Installation

`zpm load zpm-zsh/pr-os-icon`
