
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
        COALESCE(:param0, 0) = 0
        OR "SeasonID" = :param1::int
      ORDER BY totalpoints DESC, ("GoalsFor" - "GoalsAgainst") DESC;
    