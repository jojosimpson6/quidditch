
      WITH RandomSeason AS (
        SELECT "SeasonID"
        FROM public.standings
        ORDER BY RANDOM()
        LIMIT 1
      )
      SELECT 
        "FullName",
        "SeasonID",
        totalgamesplayed,
        totalpoints,
        "GoalsFor",
        "GoalsAgainst",
        ("GoalsFor" - "GoalsAgainst") as "GoalDifferential"
      FROM public.standings
      WHERE "SeasonID" = (SELECT "SeasonID" FROM RandomSeason)
      ORDER BY totalpoints DESC, ("GoalsFor" - "GoalsAgainst") DESC
      LIMIT 10;
    