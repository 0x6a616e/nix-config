{
    flake.nixosModules.base = { pkgs, ... }: {
        environment.systemPackages = with pkgs; [
            devenv
            rom
        ];
        programs.nh.enable = true;
    };
}
