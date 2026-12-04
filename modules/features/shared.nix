{
    flake.nixosModules.shared = { pkgs, ... }: {
        environment.systemPackages = with pkgs; [
            adwaita-icon-theme
            devenv
            discord
            firefox
            gnome-text-editor
            loupe
            nautilus
            papers
            pass
            resources
            rom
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
