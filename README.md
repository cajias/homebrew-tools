```
 ██╗  ██╗  ██████╗  ███╗   ███╗ ███████╗ ██████╗  ██████╗  ███████╗ ██╗    ██╗
 ██║  ██║ ██╔═══██╗ ████╗ ████║ ██╔════╝ ██╔══██╗ ██╔══██╗ ██╔════╝ ██║    ██║
 ███████║ ██║   ██║ ██╔████╔██║ █████╗   ██████╔╝ ██████╔╝ █████╗   ██║ █╗ ██║
 ██╔══██║ ██║   ██║ ██║╚██╔╝██║ ██╔══╝   ██╔══██╗ ██╔══██╗ ██╔══╝   ██║███╗██║
 ██║  ██║ ╚██████╔╝ ██║ ╚═╝ ██║ ███████╗ ██████╔╝ ██║  ██║ ███████╗ ╚███╔███╔╝
 ╚═╝  ╚═╝  ╚═════╝  ╚═╝     ╚═╝ ╚══════╝ ╚═════╝  ╚═╝  ╚═╝ ╚══════╝  ╚══╝╚══╝

              ████████╗  ██████╗   ██████╗  ██╗      ███████╗
              ╚══██╔══╝ ██╔═══██╗ ██╔═══██╗ ██║      ██╔════╝
                 ██║    ██║   ██║ ██║   ██║ ██║      ███████╗
                 ██║    ██║   ██║ ██║   ██║ ██║      ╚════██║
                 ██║    ╚██████╔╝ ╚██████╔╝ ███████╗ ███████║
                 ╚═╝     ╚═════╝   ╚═════╝  ╚══════╝ ╚══════╝
```

<p align="center">
  <strong>A personal Homebrew tap — install my CLI tools with one <code>brew install</code>.</strong>
</p>

<p align="center">
  <a href="LICENSE"><img alt="License" src="https://img.shields.io/github/license/cajias/homebrew-tools"></a>
  <img alt="Top language" src="https://img.shields.io/github/languages/top/cajias/homebrew-tools">
  <img alt="Last commit" src="https://img.shields.io/github/last-commit/cajias/homebrew-tools">
  <img alt="Ruby" src="https://img.shields.io/badge/Ruby-formulae-CC342D?logo=ruby&logoColor=white">
  <img alt="Homebrew" src="https://img.shields.io/badge/Homebrew-tap-FBB040?logo=homebrew&logoColor=white">
</p>

A [Homebrew](https://brew.sh) tap that packages a handful of personal tools as
installable formulae. Tap it once, then pull down exactly the pieces you want —
two FFmpeg-backed audio utilities and a GitLab CLI fork with SSO cookie auth —
all kept current by automated release workflows.

## ✨ Features

- **Three formulae, one tap** — `extract-audio`, `v2a`, and `glab`,
  installable individually via `brew install cajias/homebrew-tools/<name>`.
- **`extract-audio` & `v2a`** — Python + FFmpeg utilities (installed into isolated
  virtualenvs) for extracting and converting audio from media files.
- **`glab`** — a fork of the GitLab CLI adding cookie-based authentication for
  IdP/SSO (Midway) flows, prebuilt for macOS and Linux on both Intel and ARM.
- **Guided installer** — an interactive `install.sh` that taps the repo, lets you
  pick formulae, and optionally installs popular modern CLI tools.
- **Automated releases** — GitHub Actions workflows recompute SHA256 checksums and
  bump the `glab` formula automatically when upstream releases ship.
- **CI-grade local checks** — a `test.sh` harness validates Ruby/shell/Makefile
  syntax, Homebrew audits, documentation, and file permissions.

## 📦 Installation

### Quick install (recommended)

The interactive installer taps the repo and walks you through `extract-audio`,
`v2a`, and optional modern CLI tools:

```bash
curl -fsSL https://raw.githubusercontent.com/cajias/homebrew-tools/main/install.sh | bash
```

### Manual install

```bash
# Tap the repository
brew tap cajias/homebrew-tools

# Audio extraction utility
brew install cajias/homebrew-tools/extract-audio

# Video-to-audio converter
brew install cajias/homebrew-tools/v2a

# GitLab CLI fork with SSO cookie auth
brew install cajias/homebrew-tools/glab
```

## 🚀 Usage

### extract-audio / v2a

```bash
extract_audio --help
v2a --help
```

### glab

```bash
# Authenticate against an SSO-protected GitLab using a cookie file
glab auth login --hostname code.aws.dev --token "$GITLAB_PAT" --cookie-file ~/.midway/cookie

# Then use glab normally
GITLAB_HOST=code.aws.dev glab api projects
```

## 🗂️ Project Structure

```
homebrew-tools/
├── extract-audio.rb         # Formula: audio-extraction utility (Python + FFmpeg)
├── v2a.rb                   # Formula: video-to-audio converter (Python + FFmpeg)
├── glab.rb                  # Formula: GitLab CLI fork with SSO cookie auth
├── install.sh               # Interactive installer
├── test.sh                  # Local CI-equivalent test harness
├── Makefile                 # Dev targets: test, lint, help, install-help
├── LICENSE                  # MIT
└── .github/workflows/
    └── update-glab.yml      # Auto-bumps the glab formula on upstream release
```

## 🛠️ Development

This repo is a Homebrew tap: formulae live as Ruby files at the repository root,
the layout Homebrew expects.

```bash
# Run the full local test suite (mirrors CI checks)
./test.sh
# or
make test

# Audit all formulae with brew
make lint

# Show all available make targets
make help
```

`test.sh` validates Ruby formula syntax, shell-script syntax, Makefile targets,
Homebrew audits (when `brew` is available), documentation completeness, and file
permissions.

To iterate on a formula against your local checkout:

```bash
brew tap cajias/homebrew-tools "file://$(pwd)"
brew install --verbose cajias/homebrew-tools/glab
```

## 🤝 Contributing

Issues and pull requests are welcome. Please run `./test.sh` before opening a PR
and keep formula changes consistent with Homebrew's
[formula cookbook](https://docs.brew.sh/Formula-Cookbook).

## 📄 License

Released under the [MIT License](LICENSE).
