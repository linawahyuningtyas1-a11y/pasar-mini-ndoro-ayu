begin;

-- Pulihkan 11 produk Badas Extra yang terhapus oleh skrip cleanup sebelumnya.
-- Aman dijalankan ulang: produk yang sudah ada tidak akan diduplikasi.
insert into public.ndoro_products (name, category, pack, price, icon, is_available)
select v.name, 'Badas Extra', '100 pcs', v.price, '🍩', true
from (values
 ('Roti Gandum', 1000),
 ('Kukis', 1500),
 ('Pasta Segar', 1500),
 ('Mie Beras', 1500),
 ('Roti Jagung', 1500),
 ('Kain Katun', 1500),
 ('All Selai', 3000),
 ('Yoghurt Plain', 3000),
 ('Cupcake Polos', 3000),
 ('Wafel Polos', 3000),
 ('Donat Polos', 2000)
) as v(name, price)
where not exists (
 select 1
 from public.ndoro_products p
 where p.category = 'Badas Extra'
   and lower(trim(p.name)) = lower(trim(v.name))
   and lower(trim(p.pack)) = '100 pcs'
);

commit;

-- Verifikasi hasil pemulihan:
select name, category, pack, price, is_available
from public.ndoro_products
where category = 'Badas Extra'
order by name;
