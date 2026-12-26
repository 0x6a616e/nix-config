{ inputs, self, ... }: {
    flake.nixosModules.defaultConfiguration = { config, lib, pkgs, ... }: {
        imports = [
            inputs.luciole.nixosModules.default
            inputs.noctalia.nixosModules.default
            inputs.sops-nix.nixosModules.sops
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
        hardware.graphics = {
            enable = true;
            enable32Bit = true;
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
        networking = {
            networkmanager.enable = true;
            useDHCP = lib.mkDefault true;
        };
        nix = {
            settings = {
                auto-optimise-store = true;
                experimental-features = [ "nix-command" "flakes" ];
                extra-substituters = [ "https://noctalia.cachix.org" ];
                extra-trusted-public-keys = [ "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4=" ];
            };
        };
        nixpkgs = {
            config.allowUnfree = true;
            overlays = with self.overlays; [
                alacritty
                neovim
                noctalia
                tmux
                umbriel
                vcr-osd-mono
                zsh
            ];
        };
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
        security = {
            rtkit.enable = true;
            sudo.extraConfig = ''
                Defaults pwfeedback
            '';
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
            tailscale = {
                enable = true;
                authKeyFile = config.sops.secrets."tailscale/authKey".path;
            };
            udisks2.enable = true;
            upower.enable = true;
        };
        sops = {
            defaultSopsFile = ../../secrets/secrets.yaml;
            age.keyFile = "/etc/sops/age/keys.txt";
            secrets = {
                "tailscale/authKey" = { };
                "users/jan/password" = { };
                "users/jan/password".neededForUsers = true;
            };
        };
        system.stateVersion = "25.05";
        time.timeZone = "America/Monterrey";
        users = {
            mutableUsers = false;
            users.jan = {
                isNormalUser = true;
                description = "Jan";
                extraGroups = [ "networkmanager" "wheel" ];
                shell = pkgs.zsh;
                hashedPasswordFile = config.sops.secrets."users/jan/password".path;
            };
        };
    };
}
