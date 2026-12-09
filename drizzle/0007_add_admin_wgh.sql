-- Grant admin to an additional account (idempotent)

update users set role = 'admin' where lower(email) = 'wgh38417@gmail.com' and role <> 'admin';
