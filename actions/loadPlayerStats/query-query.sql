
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
      WHERE "PlayerName" = {{params.playerName}}
      ORDER BY "SeasonID" DESC, "LeagueName" ASC;
    