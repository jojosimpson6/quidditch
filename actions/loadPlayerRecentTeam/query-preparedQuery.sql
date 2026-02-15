
      SELECT DISTINCT "FullName"
      FROM public.stats
      WHERE "PlayerName" = :param0
      ORDER BY "FullName" DESC
      LIMIT 1;
    