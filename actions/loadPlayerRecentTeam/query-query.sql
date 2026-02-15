
      SELECT DISTINCT "FullName"
      FROM public.stats
      WHERE "PlayerName" = {{params.playerName}}
      ORDER BY "FullName" DESC
      LIMIT 1;
    