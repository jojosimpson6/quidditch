
      SELECT 
        "PlayerID",
        "PlayerName",
        "Position",
        "FirstName",
        "LastName"
      FROM public.players
      ORDER BY RANDOM()
      LIMIT 6;
    