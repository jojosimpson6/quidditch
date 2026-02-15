
      SELECT 
        'player' as type,
        "PlayerID"::text as id,
        "FirstName" || ' ' || "LastName" as name
      FROM public.players
      WHERE 
        COALESCE(:param0, '') = ''
        OR LOWER("FirstName" || ' ' || "LastName") LIKE LOWER('%' || :param1 || '%')
      
      UNION ALL
      
      SELECT 
        'team' as type,
        "TeamID"::text as id,
        "FullName" as name
      FROM public.teams
      WHERE 
        COALESCE(:param2, '') = ''
        OR LOWER("FullName") LIKE LOWER('%' || :param3 || '%')
      
      UNION ALL
      
      SELECT 
        'league' as type,
        "LeagueID"::text as id,
        "LeagueName" as name
      FROM public.leagues
      WHERE 
        COALESCE(:param4, '') = ''
        OR LOWER("LeagueName") LIKE LOWER('%' || :param5 || '%')
      
      LIMIT 20;
    