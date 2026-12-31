{ self, inputs, ... }: {
    flake.nixosModules.desktopConfiguration = { config, lib, modulesPath, pkgs, ... }: {
        imports = [
            (modulesPath + "/installer/scan/not-detected.nix")
            inputs.disko.nixosModules.disko
            self.nixosModules.defaultConfiguration
        ];
        boot = {
            extraModulePackages = [ ];
            initrd = {
                availableKernelModules = [ "nvme" "xhci_pci" "ahci" "usbhid" "usb_storage" "sd_mod" ];
                kernelModules = [ ];
            };
            kernelModules = [ "kvm-amd" ];
            kernelPackages = pkgs.linuxPackages_latest;
            loader = {
                efi.canTouchEfiVariables = true;
                timeout = 30;
                systemd-boot = {
                    enable = true;
                    bootCounting.enable = true;
                };
            };
        };
        disko.devices.disk.main = {
            type = "disk";
            device = "/dev/disk/by-id/nvme-SAMSUNG_MZVL81T0HFLB-00BLL_S7XKNF0Y607708";
            content = {
                type = "gpt";
                partitions = {
                    ESP = {
                        priority = 1;
                        name = "ESP";
                        start = "1M";
                        size = "1G";
                        type = "EF00";
                        content = {
                            type = "filesystem";
                            format = "vfat";
                            mountpoint = "/boot";
                            mountOptions = [ "umask=0077" ];
                        };
                    };
                    luks = {
                        size = "100%";
                        content = {
                            type = "luks";
                            name = "crypted";
                            settings.allowDiscards = true;
                            content = {
                                type = "btrfs";
                                extraArgs = [ "-f" ];
                                subvolumes = {
                                    "/root" = {
                                        mountpoint = "/";
                                        mountOptions = [
                                            "compress=zstd"
                                            "noatime"
                                        ];
                                    };
                                    "/home" = {
                                        mountpoint = "/home";
                                        mountOptions = [
                                            "compress=zstd"
                                            "noatime"
                                        ];
                                    };
                                    "/nix" = {
                                        mountpoint = "/nix";
                                        mountOptions = [
                                            "compress=zstd"
                                            "noatime"
                                        ];
                                    };
                                    "/swap" = {
                                        mountpoint = "/.swapvol";
                                        swap.swapfile.size = "64G";
                                    };
                                };
                            };
                        };
                    };
                };
            };
        };
        hardware = {
            amdgpu.opencl.enable = true;
            bluetooth.enable = true;
            cpu.amd.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
        };
        networking = {
            hostName = "desktop";
            hostId = "7e031ea3";
        };
        nixpkgs = {
            config.rocmSupport = true;
            hostPlatform = lib.mkDefault "x86_64-linux";
        };
        programs.steam.enable = true;
        services = {
            kanata = {
                enable = true;
                keyboards."main" = {
                    extraDefCfg = "process-unmapped-keys yes";
                    config = ''
                        (defsrc
                            caps a s d f j k l ; esc menu rctl
                        )

                        (defvar
                            tap-time 200
                            hold-time 250
                        )

                        (defalias
                            a (tap-hold $tap-time $hold-time a lmet)
                            s (tap-hold $tap-time $hold-time s lalt)
                            d (tap-hold $tap-time $hold-time d lsft)
                            f (tap-hold $tap-time $hold-time f lctl)
                            j (tap-hold $tap-time $hold-time j lctl)
                            k (tap-hold $tap-time $hold-time k lsft)
                            l (tap-hold $tap-time $hold-time l lalt)
                            ; (tap-hold $tap-time $hold-time ; lmet)
                            to-hrm (layer-switch hrm)
                            to-base (layer-switch base)
                        )

                        (deflayer hrm
                            esc @a @s @d @f @j @k @l @; grv prtsc @to-base
                        )

                        (deflayer base
                            _ _ _ _ _ _ _ _ _ _ prtsc @to-hrm
                        )
                    '';
                };
            };
            xserver = {
                enable = true;
                videoDrivers = [ "amdgpu" ];
                xkb = {
                    layout = "us";
                    variant = "";
                };
            };
        };
        systemd.sleep.settings.Sleep.HibernateDelaySec = "2h";
    };
}
