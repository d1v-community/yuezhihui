-- Admin role on users + triage status on feedback (idempotent)

alter table users add column if not exists role text not null default 'user';

update users set role = 'admin' where lower(email) = 'diven@d1v.ai' and role <> 'admin';

alter table feedback add column if not exists status text not null default 'open';

create index if not exists feedback_status_idx on feedback(status);
