{ self, ... }: {
    flake.nixosModules.workstation = { pkgs, ... }: {
        imports = with self.nixosModules; [
            kitty
            luciole
            noctalia
            umbriel
        ];
        environment.systemPackages = with pkgs; [
            adwaita-icon-theme
            discord
            firefox
            gnome-text-editor
            loupe
            papers
            pass
            resources
            rose-pine-cursor
            showtime
            vlc
            wl-clipboard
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
            packages = [
                pkgs.dejavu_fonts
                pkgs.nerd-fonts.jetbrains-mono
                pkgs.vcr-osd-mono
            ];
        };
        nixpkgs.overlays = [
            self.overlays.default
        ];
        programs.gnupg.agent.enable = true;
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
            upower.enable = true;
        };
    };
}
