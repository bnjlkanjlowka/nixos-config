{ ... }:

{
  services.radicale = {
    enable = true;
    settings = {
      auth = {
        type = "htpasswd";
        htpasswd_filename = "/etc/radicale/users";
        htpasswd_encryption = "bcrypt";
      };

      server.hosts = "[::]:5232";
    };
  };

  networking.firewall.allowedTCPPorts = [ 5232 ];
}
