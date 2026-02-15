
      SELECT 
        t."TeamID",
        t."FullName",
        t."City",
        t."Country",
        l."LeagueName",
        s."SeasonID",
        s.totalpoints
      FROM public.teams t
      LEFT JOIN public.leagues l ON t."LeagueID" = l."LeagueID"
      LEFT JOIN LATERAL (
        SELECT "SeasonID", totalpoints
        FROM public.standings st
        WHERE st."FullName" = t."FullName"
        ORDER BY "SeasonID" DESC
        LIMIT 1
      ) s ON true
      ORDER BY t."FullName" ASC;
    