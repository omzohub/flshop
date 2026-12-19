-- FLSHOP : à coller dans Supabase > SQL Editor > Run
create table articles (id text primary key, n text not null, c text not null, p numeric not null, s text[], d text, img text not null, created_at timestamptz default now());
alter table articles enable row level security;
create policy "tout le monde lit" on articles for select using (true);
create policy "vendeur gere" on articles for all to authenticated using (true) with check (true);
insert into storage.buckets (id, name, public) values ('photos', 'photos', true);
create policy "vendeur photos" on storage.objects for all to authenticated using (bucket_id = 'photos') with check (bucket_id = 'photos');
