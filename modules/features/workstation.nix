{ self, ... }: {
    flake.nixosModules.workstation = { pkgs, ... }: {
        imports = with self.nixosModules; [
            fonts
            kitty
            noctalia
            umbriel
        ];
        environment.systemPackages = with pkgs; [
            adwaita-icon-theme
            discord
            firefox
            gnome-text-editor
            loupe
            nautilus
            papers
            pass
            resources
            rose-pine-cursor
            showtime
            vlc
            wl-clipboard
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
