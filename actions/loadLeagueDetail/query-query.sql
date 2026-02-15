
      SELECT 
        "LeagueID",
        "LeagueName",
        "LeagueTier",
        "ValidFromDt",
        "ValidToDt"
      FROM public.leagues
      WHERE "LeagueID" = {{params.leagueId}}::int;
    