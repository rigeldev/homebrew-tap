# Rigeldev Homebrew tap

Install either CLI on Apple Silicon macOS.

```sh
brew install rigeldev/tap/obi
brew install rigeldev/tap/tesri
```

[Obi](https://obi.tech) runs the application platform locally. [Tesri](https://tesri.dev/docs/) checks permissions and verifies authorization policies. Tesri requires macOS 15 or later.

```sh
tesri --version
tesri --help
tesri push --help
tesri pull --help
tesri init demo
tesri verify demo --min-coverage 100
brew test rigeldev/tap/tesri
```

Try the [visual playground](https://playground.tesri.dev/) or [sync projects with GitHub and GitLab](https://tesri.dev/docs/playground/).

Use `brew upgrade rigeldev/tap/tesri` to upgrade or `brew uninstall rigeldev/tap/tesri` to remove the CLI.
