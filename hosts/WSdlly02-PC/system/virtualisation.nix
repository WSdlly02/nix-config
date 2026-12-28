{
  config,
  pkgs,
  ...
}:
{
  virtualisation = {
    spiceUSBRedirection.enable = true;
    libvirtd = {
      enable = true;
      onBoot = "ignore";
      onShutdown = "shutdown";
      qemu = {
        package = pkgs.qemu_kvm;
        vhostUserPackages = with pkgs; [ virtiofsd ];
        swtpm.enable = true;
        verbatimConfig = ''
          cgroup_device_acl = [
            "/dev/null", "/dev/full", "/dev/zero",
            "/dev/random", "/dev/urandom",
            "/dev/ptmx", "/dev/kvm", "/dev/kqemu",
            "/dev/rtc","/dev/hpet", "/dev/vfio/vfio",
            "/dev/kvmfr0"
          ]
        '';
      };
      hooks.qemu = {
        hugepages = pkgs.writers.writePython3 "hugepages-hook.py" { } ./hugepages-hook.py;
      };
    };
    podman = {
      enable = true;
      dockerCompat = true;
    };
    quadlet = {
      enable = true;
      autoUpdate.enable = true;
      autoEscape = true;
    };
  };
  users.users.wsdlly02.extraGroups = [ "libvirtd" ];
  programs.virt-manager.enable = true;

  boot = {
    kernelParams = [ "transparent_hugepage=madvise" ];
    kernelModules = [
      "kvm-amd"
      "kvmfr"
      "vfio_pci"
      "vfio_iommu_type1"
      "vfio"
    ];
    extraModulePackages = [ config.boot.kernelPackages.kvmfr ];
    extraModprobeConfig = ''
      options kvmfr static_size_mb=128
    '';

    initrd.availableKernelModules = [
      "vfio_pci"
      "vfio_iommu_type1"
      "vfio"
    ];
    initrd.systemd.services.igpu-vfio = {
      description = "Reserve the iGPU for Windows when the RX 6700 XT is boot VGA";
      unitConfig.DefaultDependencies = false;
      wantedBy = [ "sysinit.target" ];
      before = [
        "systemd-modules-load.service"
        "systemd-udevd.service"
        "systemd-udev-trigger.service"
      ];
      serviceConfig.Type = "oneshot";
      script = builtins.readFile ./igpu-vfio.sh;
    };
  };
  services.udev.extraRules = ''
    SUBSYSTEM=="kvmfr", GROUP="kvm", MODE="0660"
    KERNEL=="kvmfr0", OWNER="wsdlly02", GROUP="kvm", MODE="0660"
  '';
  environment.systemPackages = with pkgs; [
    looking-glass-client-dev
  ];
}
