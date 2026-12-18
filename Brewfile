# Apps
cask "ghostty"
cask "visual-studio-code"
cask "claude-code"
cask "mos"

# Fonts
cask "font-meslo-lg-nerd-font"

# Shell & terminal
brew "starship"
brew "tmux"
brew "stow"
brew "fzf"
brew "coreutils"
brew "tree"
brew "wget"

# Git & GitHub
brew "gh"

# Go
brew "go"
brew "golangci-lint"

# Python
brew "python@3.13"
brew "uv"

# Docker / containers
brew "docker"
brew "docker-buildx"
brew "docker-compose"
brew "colima", restart_service: true

# Kubernetes
brew "kubernetes-cli"
brew "kubectx"
brew "kubefwd"
brew "kind"
brew "helm"
brew "argo"
brew "argocd"

# gRPC / protobuf
brew "protobuf"
brew "grpcurl"

# Databases
brew "libpq"

# Media
brew "ffmpeg"

if ENV["HOMEBREW_DOTFILES_ENV"] == "weave"
  brew "sevenzip"

  # Databases & data
  brew "redis"
  brew "kcat"
  brew "duckdb"
  cask "dbeaver-community"

  # Cloud
  cask "gcloud-cli"
end
