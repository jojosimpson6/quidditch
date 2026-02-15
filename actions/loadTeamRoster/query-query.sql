
      SELECT DISTINCT
        s."PlayerName",
        s."Position",
        SUM(s."GamesPlayed") as "TotalGames",
        SUM(s."Goals") as "TotalGoals",
        SUM(s."GoldenSnitchCatches") as "TotalSnitches",
        SUM(s."KeeperSaves") as "TotalSaves",
        SUM(s."KeeperShotsFaced") as "TotalShotsFaced"
      FROM public.stats s
      WHERE s."FullName" = {{params.teamName}}
      GROUP BY s."PlayerName", s."Position"
      ORDER BY s."Position" ASC, s."PlayerName" ASC;
    