{ self, inputs, ... }: {
    flake.nixosModules.laptopConfiguration = { modulesPath, lib, config, pkgs, ... }: {
        imports = [
            (modulesPath + "/installer/scan/not-detected.nix")
            inputs.disko.nixosModules.disko
            self.nixosModules.defaultConfiguration
        ];
        boot = {
            extraModulePackages = [ ];
            initrd = {
                availableKernelModules = [ "nvme" "ehci_pci" "xhci_pci_renesas" "xhci_pci" "usb_storage" "sd_mod" "rtsx_pci_sdmmc" ];
                kernelModules = [ ];
                systemd = {
                    initrdBin = [ pkgs.parted ];
                    services.partprobe-gpt = {
                        description = "partprobe the luks-crypted device";
                        wantedBy = [ "initrd.target" ];
                        after = [ "cryptsetup.target" ];
                        before = [ "local-fs-pre.target" ];
                        unitConfig.DefaultDependencies = false;
                        serviceConfig.Type = "oneshot";
                        script = ''
                            partprobe /dev/mapper/crypted
                        '';
                    };
                };
            };
            kernelModules = [ "kvm-amd" ];
            kernelPackages = pkgs.linuxPackages_latest;
            loader = {
                efi.canTouchEfiVariables = true;
                systemd-boot.enable = true;
            };
        };
        disko.devices.disk.main = {
            type = "disk";
            device = "/dev/disk/by-id/nvme-KINGSTON_SNV2S1000G_50026B768684BF89";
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
                                type = "gpt";
                                partitions = {
                                    root = {
                                        size = "100%";
                                        content = {
                                            type = "btrfs";
                                            extraArgs = [ "-f" ];
                                            subvolumes = {
                                                "/rootfs" = {
                                                    mountpoint = "/";
                                                };
                                                "/nix" = {
                                                    mountOptions = [
                                                        "compress=zstd"
                                                        "noatime"
                                                    ];
                                                    mountpoint = "/nix";
                                                };
                                            };
                                        };
                                    };
                                    swap = {
                                        size = "32G";
                                        content = {
                                            type = "swap";
                                            discardPolicy = "both";
                                        };
                                    };
                                };
                            };
                        };
                    };
                };
            };
        };
        hardware = {
            bluetooth.enable = true;
            cpu.amd.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
        };
        networking = {
            hostName = "laptop";
            hostId = "bb89ad8f";
        };
        nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
        services = {
            kanata = {
                enable = true;
                keyboards."main" = {
                    extraDefCfg = "process-unmapped-keys yes";
                    config = ''
                        (defsrc
                            caps a s d f j k l ;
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
                        )

                        (deflayer hrm
                            esc @a @s @d @f @j @k @l @; 
                        )
                    '';
                };
            };
            logind.settings.Login = {
                HandlePowerKey = "lock";
                HandleLidSwitch = "sleep";
                HandleLidSwitchExternalPower = "sleep";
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
        systemd.sleep.settings.Sleep.HibernateDelaySec = "1h";
    };
}
