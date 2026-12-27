begin;
delete from public.ndoro_products
where category = 'Buah dan Sayur'
  and lower(regexp_replace(pack, '\\s+', '', 'g')) = '500+100pcs';
commit;
