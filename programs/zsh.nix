{ ... }:

{
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    shellAliases = { ls = "ls --color=auto -F"; };
    # All the init Content stuff are for the Akur8 laptop only
    initContent = ''
      autoload -U compinit
      compinit

      export PATH=$HOME/miniforge3/bin:$HOME/.miniforge/envs/buildtools/bin:/opt/homebrew/bin/:$PATH
      # MAYBE THIS WILL BE VERY PROBLEMIC ONE DAY IF I NEED TO CHANGE PYTHON_INTERPRETER
      export PYTHON_INTERPRETER=$HOME/.miniforge/envs/py311/bin/python
      # If you come from bash you might have to change your $PATH.
      export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH
      export PATH="$HOME/.local/nvim/bin:$PATH"

      export NVM_DIR="$HOME/.nvm"
      [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
      [ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

      # >>> conda initialize >>>
      # !! Contents within this block are managed by 'conda init' !!
      __conda_setup="$('/Users/Benjamin.Pasco/.miniforge/bin/conda' 'shell.zsh' 'hook' 2> /dev/null)"
      if [ $? -eq 0 ]; then
          eval "$__conda_setup"
      else
          if [ -f "/Users/Benjamin.Pasco/.miniforge/etc/profile.d/conda.sh" ]; then
              . "/Users/Benjamin.Pasco/.miniforge/etc/profile.d/conda.sh"
          else
              export PATH="/Users/Benjamin.Pasco/.miniforge/bin:$PATH"
          fi
      fi
      unset __conda_setup

      if [ -f "/Users/Benjamin.Pasco/.miniforge/etc/profile.d/mamba.sh" ]; then
          . "/Users/Benjamin.Pasco/.miniforge/etc/profile.d/mamba.sh"
      fi
      # <<< conda initialize <<<

    '';
  };
}
