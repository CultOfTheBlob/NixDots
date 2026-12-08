{
  networking.networkmanager.enable = true;
  networking.firewall.interfaces."tailscale0".allowedTCPPorts = [ 9090 ];

  services.openssh = {
    enable = true;
    settings.PasswordAuthentication = true;
  };
}
