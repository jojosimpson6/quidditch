
      SELECT 
        "FullName",
        "SeasonID",
        totalgamesplayed,
        totalpoints,
        "GoalsFor",
        "GoalsAgainst",
        ("GoalsFor" - "GoalsAgainst") as "GoalDifferential",
        homepoints,
        awaypoints,
        neutralpoints,
        homegamesplayed,
        awaygamesplayed,
        neutralgamesplayed
      FROM public.standings
      WHERE 
        COALESCE({{params.seasonId}}, 0) = 0
        OR "SeasonID" = {{params.seasonId}}::int
      ORDER BY totalpoints DESC, ("GoalsFor" - "GoalsAgainst") DESC;
    