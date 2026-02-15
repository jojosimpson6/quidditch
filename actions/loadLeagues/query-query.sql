
      SELECT 
        "LeagueID",
        "LeagueName",
        "LeagueTier",
        "ValidFromDt",
        "ValidToDt"
      FROM public.leagues
      ORDER BY "LeagueTier" ASC, "LeagueName" ASC;
    