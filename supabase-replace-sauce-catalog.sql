begin;
delete from public.ndoro_products where category = 'Badas Saus';
insert into public.ndoro_products (name, category, pack, price, icon, is_available)
values ('Mix All Saus', 'Badas Saus', '100 pcs', 3000, '🥫', true);
commit;