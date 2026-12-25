{ inputs, self, ... }: {
    flake = {
        overlays.tmux = _final: prev: {
            tmux = self.tmuxWrapper prev;
        };
        tmuxWrapper = pkgs: inputs.wrappers.lib.wrapPackage ({ config, ... }: {
            inherit pkgs;
            package = pkgs.tmux;
            flags."-f" = config.constructFiles.generatedConfig.path;
            constructFiles = {
                generatedConfig = {
                    relPath = "tmux.conf";
                    content = ''
                        set -g base-index 1
                        set -g bell-action none
                        set -g default-terminal "tmux-256color"
                        set -g focus-events off
                        set -g history-limit 10000
                        set -g mode-keys vi
                        set -g mouse on
                        set -g status-justify left
                        set -g status-keys vi
                        set -g status-left "#[fg=yellow][#h/#S] "
                        set -g status-left-length 50
                        set -g status-position bottom
                        set -g status-right ""
                        set -g status-right-length 50
                        set -g status-style "bg=default"
                        set -g visual-activity off
                        set -g visual-bell off
                        set -g visual-silence off
                        set -s escape-time 10
                        set-option -g allow-rename off
                        set-option -g renumber-windows on
                        set-option -ug message-command-style
                        set-option -ug message-format
                        set-option -ug message-style
                        setw -g aggressive-resize off
                        setw -g clock-mode-style 24
                        setw -g monitor-activity off
                        setw -g pane-base-index 1
                        setw -g window-status-current-format "#[bg=yellow] #[fg=black]#I #[fg=black]#W #[fg=black]#F "
                        setw -g window-status-format " #[fg=yellow]#I #[fg=white]#W #[fg=yellow]#F "

                        unbind C-b
                        set -g prefix C-a
                        bind -N "Send the prefix key through to the application" C-a send-prefix

                        bind -n M-h select-pane -L -Z
                        bind -n M-j select-pane -D -Z
                        bind -n M-k select-pane -U -Z
                        bind -n M-l select-pane -R -Z

                        bind | split-window -h -c "#{pane_current_path}"
                        bind - split-window -v -c "#{pane_current_path}"
                        unbind '"'
                        unbind %

                        bind -n C-h previous-window
                        bind -n C-l next-window

                        bind-key , command-prompt "rename-window '%%'"
                        bind-key c command-prompt "new-window -n '%%' -c '#{pane_current_path}'"
                    '';
                };
            };
        });
    };
}
