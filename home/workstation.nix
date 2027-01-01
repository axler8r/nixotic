{ pkgs, ... }:
{
  imports = [
    ./base.nix
    ./atuin.nix
    ./bat.nix
    ./eza.nix
    ./fd.nix
    ./gh.nix
    ./gnome.nix
    ./gpg.nix
    ./htop.nix
    ./jq.nix
    ./kitty.nix
    ./neovim.nix
    ./nh.nix
    ./opencode.nix
    ./ptyxis.nix
    ./ripgrep.nix
    ./stylix.nix
    ./vscode.nix
    ./yazi.nix
    ./zed.nix
  ];

  home.packages = with pkgs; [
    # Captures agent sessions alongside git commits
    entire

    # Runtime tools for ax (attr, output, docker/git commands)
    attr
    gum
    parallel

    # Productivity CLI tools
    orpie
    tokei
    tree

    # Media
    ffmpeg # also ax media video convert
    mpv
  ];

  home.sessionVariables = {
    EDITOR = "nvim";
  };
}
