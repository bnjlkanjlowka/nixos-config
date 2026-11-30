{ config, ... }:

{
  sops = {
    secrets.firefox-syncserver = {
      sopsFile = ../../../secrets/firefox-syncserver/secret.env;
      format = "dotenv";
    };
  };

  services.firefox-syncserver = {
    enable = true;
    secrets = config.sops.secrets.firefox-syncserver.path;
    database.type = "postgresql";

    singleNode = {
      enable = true;
      hostname = "firefox-syncserver";
      url = "http://firefox-syncserver.spb.lan:5001";
    };

    settings = {
      port = 5001;
      host = "::";
    };
  };

  networking.firewall.allowedTCPPorts = [ 5001 ];
}
