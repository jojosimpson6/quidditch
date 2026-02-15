
      SELECT 
        "FullName" as team,
        "LeagueName" as competition,
        SUM("GamesPlayed") as "TotalGames",
        SUM("Goals") as "TotalGoals",
        SUM("GoldenSnitchCatches") as "TotalSnitches",
        SUM("KeeperSaves") as "TotalSaves",
        SUM("KeeperShotsFaced") as "TotalShotsFaced"
      FROM public.stats
      WHERE "PlayerName" = :param0
      GROUP BY "FullName", "LeagueName"
      ORDER BY "FullName" ASC, "LeagueName" ASC;
    