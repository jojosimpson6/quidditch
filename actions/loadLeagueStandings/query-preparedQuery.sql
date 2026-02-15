
      SELECT 
        s."FullName",
        s."SeasonID",
        s.totalgamesplayed,
        s.totalpoints,
        s."GoalsFor",
        s."GoalsAgainst",
        (s."GoalsFor" - s."GoalsAgainst") as "GoalDifferential"
      FROM public.stats s
      WHERE s."LeagueName" = :param0
      GROUP BY s."FullName", s."SeasonID", s.totalgamesplayed, s.totalpoints, s."GoalsFor", s."GoalsAgainst"
      ORDER BY s.totalpoints DESC, (s."GoalsFor" - s."GoalsAgainst") DESC;
    