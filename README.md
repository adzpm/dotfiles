# dotfiles

<p>
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset=".github/assets/banner-dark.svg">
    <img src=".github/assets/banner-light.svg" width="830" alt="dotfiles: The personal configs I use every day">
  </picture>
  <br>
  <a href="LICENSE"><img src="https://img.shields.io/github/license/adzpm/dotfiles?color=EEEEFB&amp;label=license&amp;labelColor=1A1AC8&amp;style=flat-square" alt="License"></a>
  <a href="zed"><img src="https://img.shields.io/badge/editor-Zed-EEEEFB?labelColor=1A1AC8&amp;style=flat-square" alt="editor: Zed"></a>
  <a href="iterm2"><img src="https://img.shields.io/badge/terminal-iTerm2-EEEEFB?labelColor=1A1AC8&amp;style=flat-square" alt="terminal: iTerm2"></a>
  <a href="zsh"><img src="https://img.shields.io/badge/shell-zsh-EEEEFB?labelColor=1A1AC8&amp;style=flat-square" alt="shell: zsh"></a>
</p>

These are my personal configs, the ones I use every day on my Mac. One
folder per program, plain files, no secrets. Take the whole thing or
just the lines you like.

```sh
git clone https://github.com/adzpm/dotfiles.git
cd dotfiles
```

Then copy the files of a program to the place in the table. They replace
yours, so keep a copy first.

## What is inside

| Folder | Program | Goes to |
|---|---|---|
| [`zed`](zed) | [Zed](https://zed.dev), dressed as a JetBrains IDE | see [below](#zed) |
| [`iterm2`](iterm2) | [iTerm2](https://iterm2.com): profiles and window look | see [below](#iterm2) |
| [`zsh`](zsh) | zsh without a framework, and a prompt of its own | `~/` |

## Zed

- **Look**: JetBrains Islands themes and New UI icons, light and dark
  with the system.
- **Habits**: the JetBrains keymap, panels where IntelliJ keeps them,
  autosave when the focus leaves the file, formatting on every save.
- **Projects**: several in one window, a tab for each.
- **Reading**: brackets and indents coloured by depth, highlighting from
  the language server, its actions above the code.
- **Hints**: call parameters while typing, errors at the end of the
  line, the next keys of a shortcut.
- **Navigation**: usages in a list with a filter, search in the project
  in a window (Cmd+Shift+F), one tab per file, no tabs of deleted files.
- **Markdown**: a preview beside the text (Cmd+Shift+V).
- **Git**: who changed the current line and when, at the end of it.
- **Privacy**: no telemetry, and the AI features are off.
- **Go**: gopls and golangci-lint, with the linter's remarks in the code.
- **Languages**: Go templates, Vue, Svelte, Kotlin, Java, Ruby, Docker,
  SQL and a few more.

Zed installs the extensions by itself on the next start, and the fonts
(Menlo and the system one) come with macOS. The one thing to install by
hand is [golangci-lint](https://golangci-lint.run), version 2, for Go.

```sh
mkdir -p ~/.config/zed
cp zed/settings.json zed/keymap.json ~/.config/zed/
./zed/defaults.sh   # project tabs, a macOS setting; then restart Zed
```

## iTerm2

- **Window**: a regular title bar to drag it by, tabs on the left.
- **Colours**: JetBrains Islands Dark, the dark theme of Zed, day and
  night.
- **Profile**: 50,000 lines of scrollback, Option and Command with the
  arrows move by word and line.
- **Font**: Menlo, which comes with macOS.
- **Bell**: a flash, no sound.
- **Hotkey window**: a second profile that drops down on a double tap of
  a modifier key.

```sh
mkdir -p ~/Library/Application\ Support/iTerm2/DynamicProfiles
cp iterm2/profiles.json ~/Library/Application\ Support/iTerm2/DynamicProfiles/
./iterm2/defaults.sh   # with iTerm2 closed, from another terminal
```

The profile sets the locale to `ru_RU.UTF-8`; change `Custom Locale` to
have yours.

## zsh

The prompt is one lean line written in `.zshrc`, with no theme to install:
the path, the state of git, an arrow that turns red after an error, and
the time of a command longer than three seconds. Its colours are those of
the terminal theme.

```
~/projects/broom main >1 +2 !1 ?3 >
```

That is one commit to push, two staged files, one changed and three new.

The rest is plain zsh too, with no Oh My Zsh:

- **History**: shared by all tabs; Up finds the commands that start with
  what is already typed.
- **Completion**: a menu to walk with the arrows, any letter case.
- **Folders**: a path alone is enough to go there, `-` goes back.
- **Tab title**: the folder, or the command while it runs.
- **Plugins**: suggestions from the history and syntax colours, from
  [Homebrew](https://brew.sh).

```sh
brew install zsh-autosuggestions zsh-syntax-highlighting
cp zsh/.zshrc zsh/.zshenv zsh/.zprofile ~/
```

Completions that Homebrew does not install go to a folder of their own:

```sh
mkdir -p ~/.local/share/zsh/completions
docker completion zsh > ~/.local/share/zsh/completions/_docker
kubectl completion zsh > ~/.local/share/zsh/completions/_kubectl
```

Some lines are about this Mac only: the Android SDK, Flutter, Go,
`KUBECONFIG` and paths under `/Users/adzpm`. Drop the ones you do not
need.

## Feedback

Questions and better ideas go to the
[issues](https://github.com/adzpm/dotfiles/issues).

## License

[MIT](LICENSE)

---

<a href="https://adz.pm"><img src=".github/assets/footer.svg" alt="adzpm · adz.pm"></a>
