-- Tus historias · tabla y funciones (mismo patrón que «Tu estrategia»)
create table if not exists public.ejercicio_tus_historias (
  id uuid primary key default gen_random_uuid(),
  alumno_id uuid not null references public.alumnos(id) on delete cascade,
  created_at timestamptz not null default now(),
  datos jsonb not null,
  resultado jsonb not null default '{}'::jsonb
);
create index if not exists ejercicio_tus_historias_alumno_idx on public.ejercicio_tus_historias(alumno_id, created_at desc);
alter table public.ejercicio_tus_historias enable row level security;

create or replace function public.historias_abrir(p_email text)
returns jsonb language plpgsql security definer set search_path to 'public' as $$
declare aid uuid; nom text; inf jsonb; est jsonb;
begin
  aid := public._estrategia_alumno(p_email);
  if aid is null then return null; end if;
  select nombre into nom from public.alumnos where id = aid;
  select coalesce(jsonb_agg(jsonb_build_object('id', t.id, 'fecha', t.created_at, 'datos', t.datos, 'resultado', t.resultado) order by t.created_at desc), '[]'::jsonb)
    into inf
    from (select * from public.ejercicio_tus_historias where alumno_id = aid order by created_at desc limit 30) t;
  select jsonb_build_object('datos', e.datos, 'resultado', e.resultado, 'fecha', e.created_at) into est
    from public.ejercicio_tu_estrategia e where e.alumno_id = aid order by e.created_at desc limit 1;
  return jsonb_build_object('nombre', nom, 'informes', inf, 'estrategia', est);
end $$;

create or replace function public.historias_guardar(p_email text, p_datos jsonb, p_resultado jsonb)
returns jsonb language plpgsql security definer set search_path to 'public' as $$
declare aid uuid; r public.ejercicio_tus_historias;
begin
  aid := public._estrategia_alumno(p_email);
  if aid is null then return null; end if;
  if p_datos is null or pg_column_size(p_datos) > 200000 or pg_column_size(coalesce(p_resultado,'{}'::jsonb)) > 50000 then
    raise exception 'datos no válidos';
  end if;
  insert into public.ejercicio_tus_historias(alumno_id, datos, resultado)
    values (aid, p_datos, coalesce(p_resultado,'{}'::jsonb)) returning * into r;
  return jsonb_build_object('id', r.id, 'fecha', r.created_at);
end $$;

grant execute on function public.historias_abrir(text) to anon;
grant execute on function public.historias_guardar(text, jsonb, jsonb) to anon;
