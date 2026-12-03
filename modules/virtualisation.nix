{
  virtualisation.libvirtd.enable = true;

  # Lets VMs use USB devices plugged into the host.
  virtualisation.spiceUSBRedirection.enable = true;

  programs.virt-manager.enable = true;

  home-manager.users.sindre = {
    # Point virt-manager at the system connection (where libvirtd's default network lives) on first start.
    dconf.settings."org/virt-manager/virt-manager/connections" = {
      autoconnect = [ "qemu:///system" ];
      uris = [ "qemu:///system" ];
    };
  };
}
