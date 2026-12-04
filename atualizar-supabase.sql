BEGIN;
ALTER TABLE public.anthor_votes DROP CONSTRAINT IF EXISTS anthor_votes_place_check;
ALTER TABLE public.anthor_votes ADD CONSTRAINT anthor_votes_place_check CHECK (place BETWEEN 0 AND 15);
ALTER TABLE public.anthor_votes DROP CONSTRAINT IF EXISTS anthor_votes_date_check;
ALTER TABLE public.anthor_votes ADD CONSTRAINT anthor_votes_date_check CHECK (date BETWEEN 0 AND 7);
COMMIT;
