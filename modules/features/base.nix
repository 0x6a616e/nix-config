{ self, ... }: {
    flake.nixosModules.base = { pkgs, ... }: {
        imports = with self.nixosModules; [
            git
            neovim
            tmux
            zsh
        ];
        environment.systemPackages = with pkgs; [
            devenv
            rom
        ];
        programs.nh.enable = true;
    };
}
