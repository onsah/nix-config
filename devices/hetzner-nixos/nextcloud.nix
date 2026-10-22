{ config, pkgs, ... }:
{
  services.nextcloud = {
    enable = true;
    package = pkgs.nextcloud30;
    hostName = "nextcloud.aiono.dev";
    config.adminuser = "root";
    config.adminpassFile = "/etc/nextcloud-admin-pass";
    https = true;
    extraApps = {
      inherit (config.services.nextcloud.package.packages.apps)
        news
        tasks
        deck
        calendar
        ;
    };
    extraAppsEnable = true;
    settings = {
      # https://help.nextcloud.com/t/syncing-client-crashes-with-network-error-99/149047/22
      "bulkupload.enabled" = false;
    };
    phpPackage = [ pkgs.php83 ];
  };
}
