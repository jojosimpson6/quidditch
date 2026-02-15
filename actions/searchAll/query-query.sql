
      SELECT 
        'player' as type,
        "PlayerID"::text as id,
        "FirstName" || ' ' || "LastName" as name
      FROM public.players
      WHERE 
        COALESCE({{params.query}}, '') = ''
        OR LOWER("FirstName" || ' ' || "LastName") LIKE LOWER('%' || {{params.query}} || '%')
      
      UNION ALL
      
      SELECT 
        'team' as type,
        "TeamID"::text as id,
        "FullName" as name
      FROM public.teams
      WHERE 
        COALESCE({{params.query}}, '') = ''
        OR LOWER("FullName") LIKE LOWER('%' || {{params.query}} || '%')
      
      UNION ALL
      
      SELECT 
        'league' as type,
        "LeagueID"::text as id,
        "LeagueName" as name
      FROM public.leagues
      WHERE 
        COALESCE({{params.query}}, '') = ''
        OR LOWER("LeagueName") LIKE LOWER('%' || {{params.query}} || '%')
      
      LIMIT 20;
    