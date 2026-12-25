{ inputs, self, ... }: {
    flake = {
        overlays.zsh = _final: prev: {
            zsh = self.zshWrapper prev;
        };
        project-manager = pkgs: pkgs.writeShellApplication {
            name = "project-manager";
            runtimeInputs = with pkgs; [
                fd
                fzf
                tmux
            ];
            bashOptions = [
                "nounset"
                "pipefail"
            ];
            text = ''
                PROJECTS_FOLDER=$HOME/Projects/
                PROJECT=$(fd -t d -d 1 -C "$PROJECTS_FOLDER" --format "{.}" | fzf --tmux --print-query | tail -n 1)
                if [[ -n "$PROJECT" ]]; then
                    mkdir "$PROJECTS_FOLDER$PROJECT" 2> /dev/null
                    tmux new -d -s "$PROJECT" -c "$PROJECTS_FOLDER$PROJECT/" 2> /dev/null
                    tmux attach-session -t "$PROJECT" 2> /dev/null || tmux switch-client -t "$PROJECT" 2> /dev/null
                fi
            '';
        };
        zshWrapper = pkgs: inputs.wrappers.lib.wrapPackage ({ config, lib, ... }: {
            inherit pkgs;
            package = pkgs.zsh;
            constructFiles = {
                zshenv = {
                    relPath = "share/zsh/.zshenv";
                    content = ''
                        export EDITOR="nvim"
                        export ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="fg=8"
                        export ZSH_AUTOSUGGEST_STRATEGY="history"
                        export ZSH_HIGHLIGHT_HIGHLIGHTERS="main"
                        export ZVM_LINE_INIT_MODE="n"
                        export ZVM_SYSTEM_CLIPBOARD_ENABLED=true
                    '';
                };
                zshrc = {
                    relPath = "share/zsh/.zshrc";
                    content = ''
                        # Completion
                        autoload -Uz compinit && compinit
                        # History
                        HISTSIZE=10000
                        SAVEHIST=10000
                        set_opts=(
                            HIST_FCNTL_LOCK
                            APPEND_HISTORY
                            EXTENDED_HISTORY
                            HIST_IGNORE_ALL_DUPS
                            HIST_IGNORE_DUPS
                            HIST_IGNORE_SPACE
                            SHARE_HISTORY
                            NO_HIST_EXPIRE_DUPS_FIRST
                            NO_HIST_FIND_NO_DUPS
                            NO_HIST_SAVE_NO_DUPS
                            prompt_subst
                        )
                        for opt in "''${set_opts[@]}"; do
                            setopt "$opt"
                        done
                        unset opt set_opts
                        # Prompt
                        PS1="%m %0~ "$'\n'"| "
                        # Completion
                        zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
                        # Aliases
                        alias cp='cp -i'
                        alias grep='grep --color=auto'
                        alias ls='ls -lah --color=always --group-directories-first'
                        alias mkdir='mkdir -p'
                        alias mv='mv -i'
                        alias rm='rm -I --preserve-root'
                        alias rsync='rsync -achPvz --info=progress2'
                        alias lg="${lib.getExe pkgs.lazygit}"
                        alias t="${lib.getExe (self.project-manager pkgs)}"
                        # Plugins
                        source ${pkgs.zsh-autosuggestions}/share/zsh-autosuggestions/zsh-autosuggestions.zsh
                        source ${pkgs.zsh-syntax-highlighting}/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
                        source ${pkgs.zsh-vi-mode}/share/zsh-vi-mode/zsh-vi-mode.plugin.zsh
                        source <(${lib.getExe pkgs.fzf} --zsh)
                        eval "$(${lib.getExe pkgs.zoxide} init zsh --cmd cd)"
                    '';
                };
            };
            env.ZDOTDIR = builtins.dirOf config.constructFiles.zshenv.path;
            passthru.shellPath = config.wrapperPaths.relPath;
        });
    };
}
