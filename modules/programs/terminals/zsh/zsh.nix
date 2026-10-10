# modules/programs/terminals/zsh/zsh.nix
{ ... }:

{

  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    shellAliases = {
      # nix
      rebuild = "sudo nixos-rebuild switch --flake ~/.config/nixos";
      upgrade = "sudo nixos-rebuild switch --flake ~/.config/nixos --upgrade";
      update = "nix flake update --flake ~/.config/nixos";
      repair = "sudo nix-store --verify --repair";
      clean = "nh clean all --ask";

      # nix search aliases
      ns = "nh search --limit 5";

      # test internet connectivity
      online = "ping 1.1.1.1";

      # Shortcuts
      f = "fresh";
      q = "exit";
      c = "pyroclear"; # or Ctrl+L
      r = "code ~/.config/nixos 2>/dev/null";
      m = "micro";
      spf = "superfile";
      lg = "lazygit";
      ld = "lazydocker";
      ff = "fastfetch";
      

      # Replace common commands with better alternatives
      cd = "z"; # zoxide for smarter directory navigation
      ls = "eza"; # eza for ls with colors
      l = "ls -l --color=auto";
      tree = "eza --tree --git-ignore";
      man = "batman"; # colored man
      tf = "tail -f \"$@\" | bat --paging=never -l log";
      fdb = "fd -X bat"; # fd with bat preview
      rgb = "batgrep"; # ripgrep with bat preview
      fzf = "fzf --preview \"bat --color=always --style=numbers --line-range=:500 {}\""; # fzf with bat preview panel
      tn = "tmux new -s";
      ta = "tmux attach -t";
      tl = "tmux list-sessions";

      ssh = "TERM=xterm-256color ssh"; # ensure correct terminal type for ssh sessions

      # aliases for my custom functions
      nixos-btw = "myfsinfo"; # print filesystem creation date

      # Git aliases
      gs = "git status";
      ga = "git add";
      gc = "git commit";
      gp = "git push";
      gl = "git pull";
      glog = "git log --graph --pretty=format:'\''%C(magenta)%h%Creset %w(72,1,2)%Cgreen(%cr) -%C(bold green)%d%Creset %s %C(bold blue)<%an>%Creset'\'' --abbrev-commit --date=relative";

      # File operations
      cp = "cp -i"; # Confirm before overwriting
      mv = "mv -i"; # Confirm before overwriting
      trash = "gio trash"; # move to trash instead of deleting
    };

    initContent = ''

      # Global aliases for colored help output
      alias -g -- -h='-h 2>&1 | bat --language=help --style=plain'
      alias -g -- --help='--help 2>&1 | bat --language=help --style=plain'

      myfsinfo() {
        DEVICE=$(df / | awk 'NR==2 {print $1}')
        sudo tune2fs -l "$DEVICE" | grep 'Filesystem created:'
      }

      # Pull request tracker for nixpkgs
      nixpr() {
		nixpkgs-track $1
      }

      # Allow bang (!) history
      setopt BANG_HIST

      please() {
        sudo $(fc -ln -1)
      }

      bindkey "^[[1;5C" forward-word  # ctrl+left arrow
      bindkey "^[[1;5D" backward-word # ctrl+right arrow
      bindkey "^H" backward-kill-word # ctrl+backspace
      bindkey "^R" history-incremental-search-backward # ctrl+r history search
      bindkey "^F" autosuggest-accept # ctrl+f accept autosuggestion


      # Enable color support
      export CLICOLOR=1
      export LSCOLORS=GxFxCxDxBxegedabagaced

      # Set default editor
      export EDITOR=fresh

      # Add custom functions
      function mkcd() {
        mkdir -p "$1" && cd "$1"
      }

      function extract() {
        if [ -f "$1" ] ; then
          case "$1" in
            *.tar.bz2)   tar xjf "$1"     ;;
            *.tar.gz)    tar xzf "$1"     ;;
            *.bz2)       bunzip2 "$1"     ;;
            *.rar)       unrar e "$1"     ;;
            *.gz)        gunzip "$1"      ;;
            *.tar)       tar xf "$1"      ;;
            *.tbz2)      tar xjf "$1"     ;;
            *.tgz)       tar xzf "$1"     ;;
            *.zip)       unzip "$1"       ;;
            *.Z)         uncompress "$1"  ;;
            *.7z)        7z x "$1"        ;;
            *)           echo "'$1' cannot be extracted via extract()" ;;
          esac
        else
          echo "'$1' is not a valid file"
        fi
      }

      # Quick directory navigation
      function qcd() {
        cd "$(find . -type d | fzf)"
      }

      # Quick grep
      function qgrep() {
        grep -r "$1" . | fzf
      }

      eval "$(zoxide init zsh)"
    '';

    history = {
      expireDuplicatesFirst = true;
      ignoreSpace = false;
      save = 15000;
      share = true;
    };

    plugins = [
      {
        name = "zsh-colored-man-pages";
        file = "colored-man-pages.plugin.zsh";
        src = builtins.fetchGit {
          url = "https://github.com/ael-code/zsh-colored-man-pages";
          rev = "57bdda68e52a09075352b18fa3ca21abd31df4cb";
        };
      }
      {
        name = "zsh-syntax-highlighting";
        file = "zsh-syntax-highlighting.zsh";
        src = builtins.fetchGit {
          url = "https://github.com/zsh-users/zsh-syntax-highlighting";
          rev = "932e29a0c75411cb618f02995b66c0a4a25699bc";
        };
      }
      {
        name = "pure";
        src = builtins.fetchGit {
          url = "https://github.com/sindresorhus/pure";
          rev = "8ec575c886c8bb33a87f80b9710ee5e379a0b589";
        };
      }
    ];
  };
}
