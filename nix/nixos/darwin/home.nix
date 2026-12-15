{ config, pkgs, unstable, ... }: {

  imports = [
    ../manjaro/zsh
    ./setup-ssh.nix
  ];

  home.packages = with pkgs; [
    config.nix.package
    unstable.obsidian
    unstable.vscode
    unstable.neovim
    unstable.intellij-idea
    unstable.opentofu
    jdk25_headless
    maven
    nodejs_22
    python312
    terraform
    unstable.go
    unstable.rustup
    sqlite
    unstable.iterm2
    stack
    ghc
    elan
    unstable.texliveFull
    unstable.uv
    unstable.typst
    unstable.tinymist
    cairo
    pkg-config
    lua
    luarocks
  ];

  home.stateVersion = "24.11";
}
