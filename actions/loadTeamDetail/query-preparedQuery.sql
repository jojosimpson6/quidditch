
      SELECT 
        "TeamID",
        "FullName",
        "Nickname",
        "City",
        "Country",
        "LeagueID"
      FROM public.teams
      WHERE "FullName" = :param0;
    