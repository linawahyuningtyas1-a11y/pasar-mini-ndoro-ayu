begin;
delete from public.ndoro_products
where
 (category = 'Gula' and pack = '50 pcs')
 or (category = 'Badas Susu' and pack = '100 pcs')
 or (category = 'Badas Madu' and pack = '50 pcs')
 or (category = 'Altam & Albeg' and pack = '50 pcs')
 or (category = 'Badas Extra' and pack = '100 pcs');
commit;