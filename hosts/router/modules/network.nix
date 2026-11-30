{ ... }:

{
  systemd.network = {
    config = {
      networkConfig = {
        IPv4Forwarding = true;
        IPv6Forwarding = true;
      };
    };

    links = {
      "10-wan0" = {
        matchConfig.MACAddress = "BC:24:11:FB:E6:A9";
        linkConfig.Name = "wan0";
      };

      "10-lan0" = {
        matchConfig.MACAddress = "BC:24:11:FD:70:15";
        linkConfig.Name = "lan0";
      };
    };

    networks = {
      "10-wan" = {
        matchConfig.Name = "wan0";
        linkConfig = {
          MACAddress = "F0:B4:D2:A6:C6:C0";
        };
        networkConfig = {
          IPv6AcceptRA = true;
          DHCP = "yes";
        };
      };

      "10-lan0" = {
        matchConfig.Name = "lan0";
        address = [
          "192.168.30.1/24"
          "fd00:30::1/64"
          "2a05:3580:fe47:e700::30:1/64"
        ];

        networkConfig = {
          DHCP = "no";
          DHCPServer = true;
          IPv6SendRA = true;
          DHCPPrefixDelegation = true;
          IPv6AcceptRA = false;
          IPv6PrivacyExtensions = false;
        };

        dhcpServerConfig = {
          ServerAddress = "192.168.30.1/24";
          PoolOffset = 100;
          PoolSize = 100;

          EmitDNS = true;
          DNS = "192.168.30.1";

          EmitNTP = true;
          NTP = "192.168.30.1";

          EmitRouter = true;
          Router = "192.168.30.1";

          EmitDomain = true;
          Domain = "spb.lan";

          PersistLeases = true;
        };

        dhcpServerStaticLeases = [
          {
            MACAddress = "9C:6B:00:A0:FD:B2";
            Address = "192.168.30.101";
            Hostname = "machine.spb.lan";
          }

          {
            MACAddress = "BC:24:11:20:E6:68";
            Address = "192.168.30.112";
            Hostname = "server.spb.lan";
          }
        ];

        dhcpPrefixDelegationConfig = {
          UplinkInterface = "wan0";
          SubnetId = "auto";
          Announce = true;
          Assign = false;
        };

        ipv6SendRAConfig = {
          EmitDNS = true;
          DNS = "_link_local";
        };

        ipv6Prefixes = [
          {
            AddressAutoconfiguration = true;
            Prefix = "fd00:30::/64";
          }
        ];
      };
    };
  };
}
