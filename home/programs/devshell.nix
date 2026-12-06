{ ... }:

{
  programs.git.ignores = [ ".direnv" ".venv" "result" ];

  programs.fish.functions.mkdev = ''
    if test (count $argv) -ne 1
        echo "usage: mkdev <template>"
        return 1
    end
    if test "$PWD" = "$HOME"
        echo "mkdev: refusing to run in $HOME"
        return 1
    end
    if test -e flake.nix; or test -e .envrc
        echo "mkdev: flake.nix or .envrc already exists here"
        return 1
    end
    nix flake init -t "$HOME/nixos#$argv[1]"; or return
    test -d .git; or git init -q
    git add flake.nix .envrc
    direnv allow
  '';

  programs.fish.interactiveShellInit = ''
    complete -c mkdev -f -a "(path filter -d $HOME/nixos/dev-shells/* | path basename)"
  '';
}
