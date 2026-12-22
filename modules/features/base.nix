{ self, ... }: {
    flake.nixosModules.base = { pkgs, ... }: {
        imports = with self.nixosModules; [
            zsh
        ];
        environment.systemPackages = with pkgs; [
            neovim
            ripgrep
            rom
            tmux
            tree-sitter
        ];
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
        nixpkgs.overlays = [
            self.overlays.default
        ];
        programs = {
            git = {
                enable = true;
                config = {
                    init = {
                        defaultBranch = "main";
                    };
                    user = {
                        name = "jan";
                        email = "jan.reyes.contact@gmail.com";
                    };
                };
            };
            nh.enable = true;
        };
        services.udisks2.enable = true;
        system.stateVersion = "25.05";
        time.timeZone = "America/Monterrey";
    };
}
