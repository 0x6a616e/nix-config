{
    flake.nixosModules.shared = { pkgs, ... }: {
        environment.systemPackages = with pkgs; [
            adwaita-icon-theme
            devenv
            discord
            firefox
            gnome-text-editor
            gnome.gvfs
            loupe
            nautilus
            papers
            pass
            resources
            showtime
            vlc
            wl-clipboard
        ];

        programs = {
            gnupg.agent.enable = true;
            nh.enable = true;
        };
    };
}
