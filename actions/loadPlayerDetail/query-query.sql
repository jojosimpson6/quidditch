
      SELECT 
        p."PlayerID",
        p."PlayerName",
        p."FirstName",
        p."LastName",
        p."Position",
        p."DOB",
        p."Height",
        p."Weight",
        p."Handedness",
        p."Gender",
        n."Nation"
      FROM public.players p
      LEFT JOIN public.nations n ON p."NationalityID" = n."NationID"
      WHERE p."PlayerID" = {{params.playerId}}::int;
    