{sld,...}:{
  services.caddy = {
    enable = true;
    virtualHosts = {
      "ci.${sld}" = {
        extraConfig = ''
          reverse_proxy localhost:8080
        '';
      };
      "www.${sld}" = {
        extraConfig = ''
          handle /files {
            respond 404
          }

          handle_path /files/* {
            root * /srv/share

            @directFile {
              not path */
              file {path}
            }

            handle @directFile {
              file_server
            }

            handle {
              respond 404
            }
          }

          handle {
            root * /srv/www
            encode zstd gzip
            file_server
          }
        '';
      };
    };
  };
}
