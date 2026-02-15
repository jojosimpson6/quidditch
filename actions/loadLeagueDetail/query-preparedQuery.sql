
      SELECT 
        "LeagueID",
        "LeagueName",
        "LeagueTier",
        "ValidFromDt",
        "ValidToDt"
      FROM public.leagues
      WHERE "LeagueID" = :param0::int;
    