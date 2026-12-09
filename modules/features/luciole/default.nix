{ inputs, ... }: {
    flake.nixosModules.luciole = {
        imports = [
            inputs.luciole.nixosModules.default
        ];
        programs.luciole.enable = true;
    };
}
