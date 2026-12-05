{ pkgs, inputs, ... }:
{
  # CLI tooling (everything that used to be Homebrew `brew`), now from Nix.
  # Interactive tools with their own home-manager module (fzf, bat, eza, zoxide,
  # gh, btop, git, tmux, neovim, sesh) are configured in Phase 4 instead of here.
  home.packages = with pkgs; [
    # modern basics
    ripgrep
    wimlib # WIM images (wimlib-imagex); from nixpkgs because brew cannot install it here
    fd
    jq
    yq-go
    fastfetch # system info splash (neofetch is archived)
    (callPackage ../../pkgs/mtop.nix { }) # Apple Silicon monitor (`sudo mtop`); not in nixpkgs

    # git tooling
    lazygit

    # tmux session manager (used by the sesh popup + wts alias)
    sesh

    # kubernetes
    kubectl
    kubernetes-helm
    k3d
    kubectx
    kubeconform

    # cloud / work auth
    awscli2
    # from the pinned nixpkgs-azure input (fabric is broken on unstable; see flake.nix)
    inputs.nixpkgs-azure.legacyPackages.${pkgs.stdenv.hostPlatform.system}.azure-cli
    saml2aws
    _1password-cli # `op` — agent sessions read the DT hub-Vault root token from 1Password

    # databases (postgres CLI client with autocompletion; servers run in docker/k8s)
    pgcli

    # macOS: set the default browser from the CLI (`defaultbrowser browser` = Brave;
    # macOS still asks for one confirmation click — not settable declaratively)
    defaultbrowser

    # agent/scripting runtime (macOS system python3 is EOL 3.9); pip covers
    # ad-hoc installs into venvs — the nix site-packages itself is immutable
    (python3.withPackages (ps: [
      ps.pip
      ps.pyyaml
    ]))

    # neovim toolchain — runtimes, language servers, formatters, linters
    nodejs_26
    pnpm
    typescript
    typescript-language-server
    vscode-langservers-extracted
    tailwindcss-language-server
    lua-language-server
    biome
    prettier
    stylua
    shellcheck
    tree-sitter
  ];
}
