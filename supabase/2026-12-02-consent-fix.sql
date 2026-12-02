-- Run once in Supabase: SQL Editor > New query > paste > Run.
-- New contributions with a recording must have consent. Older ones (and any an editor
-- approves or declines) can still be updated, so editors can review them.
alter table public.contributions add column if not exists consent boolean not null default false;
alter table public.contributions drop constraint if exists recordings_need_consent;
alter table public.contributions add constraint recordings_need_consent
  check (consent or status <> 'pending' or (clip = '' and clip_slow = '')) not valid;
