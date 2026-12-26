{ inputs, self, ... }: {
    flake.nixosModules.defaultConfiguration = { config, pkgs, ... }: {
        imports = [
            inputs.luciole.nixosModules.default
            inputs.noctalia.nixosModules.default
            inputs.umbriel.nixosModules.default
        ];
        environment.systemPackages = with pkgs; [
            adwaita-icon-theme
            alacritty
            discord
            firefox
            fzf
            gnome-text-editor
            lazygit
            loupe
            neovim
            papers
            pass
            resources
            ripgrep
            rom
            rose-pine-cursor
            showtime
            tmux
            tree-sitter
            vlc
            wl-clipboard
            zoxide
        ];
        fonts = {
            fontconfig = {
                enable = true;
                defaultFonts = {
                    monospace = [ "JetBrainsMono Nerd Font" ];
                    sansSerif = [ "DejaVu Sans" ];
                    serif = [ "DejaVu Serif" ];
                };
            };
            packages = with pkgs; [
                dejavu_fonts
                nerd-fonts.jetbrains-mono
                vcr-osd-mono
            ];
        };
        i18n = {
            defaultLocale = "en_US.UTF-8";
            extraLocaleSettings = {
                LC_ADDRESS = "es_MX.UTF-8";
                LC_IDENTIFICATION = "es_MX.UTF-8";
                LC_MEASUREMENT = "es_MX.UTF-8";
                LC_MONETARY = "es_MX.UTF-8";
                LC_NAME = "es_MX.UTF-8";
                LC_NUMERIC = "es_MX.UTF-8";
                LC_PAPER = "es_MX.UTF-8";
                LC_TELEPHONE = "es_MX.UTF-8";
                LC_TIME = "es_MX.UTF-8";
            };
        };
        nixpkgs.overlays = with self.overlays; [
            alacritty
            neovim
            noctalia
            tmux
            umbriel
            vcr-osd-mono
            zsh
        ];
        programs = {
            direnv.enable = true;
            git = {
                enable = true;
                config = {
                    init.defaultBranch = "main";
                    user = {
                        name = "jan";
                        email = "jan.reyes.contact@gmail.com";
                    };
                };
            };
            gnupg.agent.enable = true;
            luciole.enable = true;
            nh.enable = true;
            noctalia = {
                enable = true;
                recommendedServices.enable = true;
                package = pkgs.noctalia.wrap {
                    settings = self.noctaliaSettings.${config.networking.hostName};
                };
            };
            umbriel = {
                enable = true;
                package = pkgs.umbriel.wrap {
                    settings = self.umbrielSettings.${config.networking.hostName};
                };
            };
            zsh.enable = true;
        };
        services = {
            displayManager.ly.enable = true;
            gvfs.enable = true;
            pipewire = {
                enable = true;
                alsa = {
                    enable = true;
                    support32Bit = true;
                };
                pulse.enable = true;
            };
            power-profiles-daemon.enable = true;
            udisks2.enable = true;
            upower.enable = true;
        };
        system.stateVersion = "25.05";
        time.timeZone = "America/Monterrey";
    };
}
