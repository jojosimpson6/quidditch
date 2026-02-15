
      SELECT 
        "PlayerName",
        "Position",
        "SeasonID",
        "LeagueName",
        "GamesPlayed",
        "Goals",
        "GoldenSnitchCatches",
        "KeeperSaves",
        "KeeperShotsFaced"
      FROM public.stats
      WHERE "PlayerName" = :param0
      ORDER BY "SeasonID" DESC, "LeagueName" ASC;
    