-- =====================================================================
-- MAGANGIN-UMS — Seed Profil 5 Role & Relasi Bimbingan (Idempotent)
-- Project: jpvmfcysamqwzqevoflf
--
-- Aman untuk kolom profiles.role bertipe text MAUPUN enum user_role
-- (mendeteksi label enum otomatis seperti 'dospem'/'dosen' & 'doslap'/'lapangan').
--
-- CARA PAKAI:
-- 1. Pastikan supabase/schema.sql sudah dijalankan lebih dulu.
-- 2. Buat akun yang belum ada di Supabase Dashboard:
--    Authentication -> Users -> Add user -> Create new user
--    (CENTANG "Auto Confirm User"!).
-- 3. Jalankan seluruh SQL ini di SQL Editor.
-- =====================================================================

do $$
declare
  v_role_type text;
  v_is_enum boolean;
  v_has_full_name boolean;
  v_lbl_admin text;
  v_lbl_kaprodi text;
  v_lbl_mahasiswa text;
  v_lbl_lapangan text;
  v_lbl_dosen text;
  r record;
  v_target_role text;
begin
  select format_type(a.atttypid, a.atttypmod), (t.typtype = 'e')
    into v_role_type, v_is_enum
  from pg_attribute a
  join pg_class c on c.oid = a.attrelid
  join pg_namespace n on n.oid = c.relnamespace
  join pg_type t on t.oid = a.atttypid
  where n.nspname = 'public'
    and c.relname = 'profiles'
    and a.attname = 'role';

  select exists (
    select 1
    from information_schema.columns
    where table_schema = 'public'
      and table_name = 'profiles'
      and column_name = 'full_name'
  ) into v_has_full_name;

  if coalesce(v_is_enum, false) then
    select e.enumlabel into v_lbl_admin from pg_enum e join pg_type t on t.oid = e.enumtypid where format_type(t.oid, null) = v_role_type and lower(e.enumlabel) = 'admin' limit 1;
    select e.enumlabel into v_lbl_kaprodi from pg_enum e join pg_type t on t.oid = e.enumtypid where format_type(t.oid, null) = v_role_type and lower(e.enumlabel) = 'kaprodi' limit 1;
    select e.enumlabel into v_lbl_mahasiswa from pg_enum e join pg_type t on t.oid = e.enumtypid where format_type(t.oid, null) = v_role_type and lower(e.enumlabel) in ('mahasiswa', 'mhs') limit 1;
    select e.enumlabel into v_lbl_lapangan from pg_enum e join pg_type t on t.oid = e.enumtypid where format_type(t.oid, null) = v_role_type and lower(e.enumlabel) in ('lapangan', 'doslap', 'pembimbing_lapangan', 'pembimbing lapangan') limit 1;
    select e.enumlabel into v_lbl_dosen from pg_enum e join pg_type t on t.oid = e.enumtypid where format_type(t.oid, null) = v_role_type and lower(e.enumlabel) in ('dosen', 'dospem', 'dosen_pembimbing', 'dosen pembimbing') limit 1;
    if v_lbl_admin is null or v_lbl_kaprodi is null or v_lbl_mahasiswa is null or v_lbl_lapangan is null or v_lbl_dosen is null then
      raise exception 'Label enum % belum lengkap (ditemukan: admin=%, kaprodi=%, mahasiswa=%, lapangan=%, dosen=%)',
        v_role_type, v_lbl_admin, v_lbl_kaprodi, v_lbl_mahasiswa, v_lbl_lapangan, v_lbl_dosen;
    end if;
  else
    v_lbl_admin := 'admin';
    v_lbl_kaprodi := 'kaprodi';
    v_lbl_mahasiswa := 'mahasiswa';
    v_lbl_lapangan := 'lapangan';
    v_lbl_dosen := 'dosen';
  end if;

  for r in
    select u.id, u.email, v.nama, v.role_key, v.nim, v.nidn, v.program_studi, v.jabatan, v.mitra
    from (
      values
        ('admin@gmail.com',     'Admin Magang',        'admin',     null,          null,         'Informatika', null,                  null),
        ('kaprodi@gmail.com',   'Kaprodi Informatika', 'kaprodi',   null,          '0601018001', 'Informatika', null,                  null),
        ('nadia@gmail.com',     'Nadia Putri',         'mahasiswa', '20220104001', null,         'Informatika', null,                  null),
        ('mahasiswa@gmail.com', 'Tiara Amelia',        'mahasiswa', '20220104017', null,         'Informatika', null,                  null),
        ('doslap@gmail.com',    'Budi Hartono',        'lapangan',  null,          null,         null,          'Pembimbing Lapangan', 'PT Nusantara Teknologi'),
        ('dospem@gmail.com',    'Dr. Rina Handayani',  'dosen',     null,          '0612048801', 'Informatika', null,                  null)
    ) as v(email, nama, role_key, nim, nidn, program_studi, jabatan, mitra)
    join auth.users u on lower(u.email) = lower(v.email)
  loop
    v_target_role := case r.role_key
      when 'admin' then v_lbl_admin
      when 'kaprodi' then v_lbl_kaprodi
      when 'mahasiswa' then v_lbl_mahasiswa
      when 'lapangan' then v_lbl_lapangan
      when 'dosen' then v_lbl_dosen
    end;

    if v_has_full_name then
      execute format(
        $sql$
          insert into public.profiles (id, email, full_name, nama, role, nim, nidn, program_studi, jabatan, mitra)
          values ($1, $2, $3, $3, $4::%s, $5, $6, $7, $8, $9)
          on conflict (id) do update set
            email         = excluded.email,
            full_name     = case
                              when lower(coalesce(public.profiles.full_name, '')) in ('', 'admin', 'kaprodi', 'mahasiswa', 'nadia', 'doslap', 'dospem')
                              then excluded.full_name
                              else public.profiles.full_name
                            end,
            nama          = coalesce(nullif(public.profiles.nama, ''), excluded.nama),
            role          = excluded.role,
            nim           = coalesce(public.profiles.nim, excluded.nim),
            nidn          = coalesce(public.profiles.nidn, excluded.nidn),
            program_studi = coalesce(public.profiles.program_studi, excluded.program_studi),
            jabatan       = coalesce(public.profiles.jabatan, excluded.jabatan),
            mitra         = coalesce(public.profiles.mitra, excluded.mitra)
        $sql$,
        v_role_type
      ) using r.id, r.email, r.nama, v_target_role, r.nim, r.nidn, r.program_studi, r.jabatan, r.mitra;
    else
      execute format(
        $sql$
          insert into public.profiles (id, email, nama, role, nim, nidn, program_studi, jabatan, mitra)
          values ($1, $2, $3, $4::%s, $5, $6, $7, $8, $9)
          on conflict (id) do update set
            email         = excluded.email,
            nama          = coalesce(nullif(public.profiles.nama, ''), excluded.nama),
            role          = excluded.role,
            nim           = coalesce(public.profiles.nim, excluded.nim),
            nidn          = coalesce(public.profiles.nidn, excluded.nidn),
            program_studi = coalesce(public.profiles.program_studi, excluded.program_studi),
            jabatan       = coalesce(public.profiles.jabatan, excluded.jabatan),
            mitra         = coalesce(public.profiles.mitra, excluded.mitra)
        $sql$,
        v_role_type
      ) using r.id, r.email, r.nama, v_target_role, r.nim, r.nidn, r.program_studi, r.jabatan, r.mitra;
    end if;
  end loop;
end $$;

-- Hubungkan Nadia Putri & Tiara Amelia ke Dr. Rina (dosen) & Pembimbing Lapangan (lapangan)
do $$
declare
  v_dosen_id uuid;
  v_lapangan_id uuid;
  v_lapangan_name text;
begin
  select p.id into v_dosen_id
  from public.profiles p
  where lower(p.role::text) in ('dosen', 'dospem', 'dosen_pembimbing', 'dosen pembimbing')
  order by case when lower(p.email) = 'dospem@gmail.com' or lower(coalesce(p.nama, '')) like '%rina%' then 0 else 1 end,
           p.email asc
  limit 1;

  select p.id, p.nama into v_lapangan_id, v_lapangan_name
  from public.profiles p
  where lower(p.role::text) in ('lapangan', 'doslap', 'pembimbing_lapangan', 'pembimbing lapangan')
  order by case when lower(p.email) = 'doslap@gmail.com' then 0 else 1 end,
           p.email asc
  limit 1;

  insert into public.pembimbing_mahasiswa (mahasiswa_id, dosen_id, lapangan_id, nama_pembimbing_lapangan, updated_at)
  select m.id, v_dosen_id, v_lapangan_id, v_lapangan_name, now()
  from public.profiles m
  where lower(m.email) in ('nadia@gmail.com', 'mahasiswa@gmail.com')
    and lower(m.role::text) in ('mahasiswa', 'mhs')
  on conflict (mahasiswa_id) do update set
    dosen_id                 = coalesce(excluded.dosen_id, public.pembimbing_mahasiswa.dosen_id),
    lapangan_id              = coalesce(excluded.lapangan_id, public.pembimbing_mahasiswa.lapangan_id),
    nama_pembimbing_lapangan = coalesce(excluded.nama_pembimbing_lapangan, public.pembimbing_mahasiswa.nama_pembimbing_lapangan),
    updated_at               = now();
end $$;

-- Cek hasil akhir akun & relasi bimbingan
select p.nama, u.email, p.role::text as role, p.nim, p.nidn, pm.dosen_id, pm.lapangan_id
from auth.users u
left join public.profiles p on p.id = u.id
left join public.pembimbing_mahasiswa pm on pm.mahasiswa_id = u.id
order by p.role::text nulls last, u.email;
