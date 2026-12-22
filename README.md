# dotfiles

<p>
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset=".github/assets/banner-dark.svg">
    <img src=".github/assets/banner-light.svg" width="830" alt="dotfiles: The personal configs I use every day">
  </picture>
  <br>
  <a href="LICENSE"><img src="https://img.shields.io/github/license/adzpm/dotfiles?color=EEEEFB&amp;label=license&amp;labelColor=1A1AC8&amp;style=flat-square" alt="License"></a>
  <a href="zed"><img src="https://img.shields.io/badge/editor-Zed-EEEEFB?labelColor=1A1AC8&amp;style=flat-square" alt="editor: Zed"></a>
</p>

These are my personal configs, the ones I use every day on my Mac. One
folder per program, plain files, no secrets. Take the whole thing or
just the lines you like.

```sh
git clone https://github.com/adzpm/dotfiles.git
cd dotfiles
cp ~/.config/zed/settings.json ~/.config/zed/settings.json.bak   # keep yours, if you have one
cp zed/settings.json ~/.config/zed/settings.json
```

## What is inside

| Folder | Program | Goes to |
|---|---|---|
| [`zed`](zed) | [Zed](https://zed.dev), dressed as a JetBrains IDE | `~/.config/zed/` |

## Zed

- **Look**: JetBrains Islands themes and New UI icons, light and dark
  with the system.
- **Habits**: the JetBrains keymap, panels where IntelliJ keeps them,
  autosave when the focus leaves the file.
- **Go**: gopls and golangci-lint, with the linter's remarks in the code.
- **Languages**: Go templates, Vue, Svelte, Kotlin, Java, Ruby, Docker,
  SQL and a few more.

Zed installs the extensions by itself on the next start, and the fonts
(Menlo and the system one) come with macOS. The one thing to install by
hand is [golangci-lint](https://golangci-lint.run), version 2, for Go.

## Feedback

Questions and better ideas go to the
[issues](https://github.com/adzpm/dotfiles/issues).

## License

[MIT](LICENSE)

---

<a href="https://adz.pm"><img src=".github/assets/footer.svg" alt="adzpm · adz.pm"></a>
