# homebrew-tap

Personal Homebrew tap for xxnuo's packages.

## Usage

```bash
brew tap xxnuo/tap
```

If Homebrew prompts about an untrusted third-party tap, trust it first:

```bash
brew trust xxnuo/tap
```

### Casks

- **`lfc`** — Multi-platform proxy client based on Concord with built-in LazyCat support ([xxnuo/lfc](https://github.com/xxnuo/lfc))
  ```bash
  brew install --cask xxnuo/tap/lfc
  ```
- **`lzc-browser`** — Web browser built on Chromium and Brave with LazyCat integration ([lazycat.cloud](https://lazycat.cloud/))
  ```bash
  brew install --cask xxnuo/tap/lzc-browser
  ```
- **`lzc-browser-nightly`** — Nightly channel of LazyCat Browser ([lazycat.cloud](https://lazycat.cloud/))
  ```bash
  brew install --cask xxnuo/tap/lzc-browser-nightly
  ```
