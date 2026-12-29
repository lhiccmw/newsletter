-- 通訊稿收集（project ref upbjjbrqtlrpznnyydbx）only.
-- Adds optional 義工協助人數 as public.submissions.volunteer_count.
-- Nullable text, default empty. Safe to re-run. Does not change existing row values
-- except filling the new column with the default. Does not change RLS policies.
-- Table-level grants already cover new columns; no column-level grants or RPC to update.
--
-- Apply this before deploying a site build that reads or writes volunteer_count.
--
-- Rollback (drops only this column):
--   alter table public.submissions drop column if exists volunteer_count;

alter table public.submissions
  add column if not exists volunteer_count text default '';
