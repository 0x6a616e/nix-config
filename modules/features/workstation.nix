{
    flake.nixosModules.workstation = { pkgs, ... }: {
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
            showtime
            vlc
            wl-clipboard
        ];
        programs.gnupg.agent.enable = true;
    };
}
