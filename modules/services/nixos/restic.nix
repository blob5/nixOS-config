{
  services.restic.backups = {
    immich-pi = {
      repository = "sftp:restic-pi:/home/blob/restic/core-immich";
      passwordFile = "/var/lib/restic-secrets/immich-pi";

      paths = [
        "/srv/immich/data"
      ];

      initialize = true;

      pruneOpts = [
        "--keep-daily 14"
        "--keep-weekly 8"
        "--keep-monthly 12"
      ];

      runCheck = true;

      timerConfig = {
        OnCalendar = "03:00";
        Persistent = true;
      };
    };

    immich-hostbrr = {
      repository = "sftp:restic-hostbrr:/home/blob5com/core-immich";
      passwordFile = "/var/lib/restic-secrets/immich-hostbrr";

      paths = [
        "/srv/immich/data"
      ];

      initialize = true;

      pruneOpts = [
        "--keep-daily 14"
        "--keep-weekly 8"
        "--keep-monthly 12"
      ];

      runCheck = true;

      timerConfig = {
        OnCalendar = "03:00";
        Persistent = true;
      };
    };
  };
}