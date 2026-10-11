-- 주문 받기 on/off 스위치
-- Supabase 대시보드 > SQL Editor 에서 이 파일 전체를 붙여넣고 실행하세요.
--
-- 바리스타 화면에서 끄면 손님 화면에서 주문 버튼이 막힙니다.
-- 이 상태는 DB에 저장해야 합니다. 바리스타 태블릿에만 저장하면
-- 손님 휴대폰이 그 사실을 알 방법이 없기 때문입니다.

-- 1) 설정 테이블 (항상 한 줄만 존재)
create table if not exists public.settings (
  id          int primary key,
  orders_open boolean not null default true,
  updated_at  timestamptz not null default now(),
  constraint settings_single_row check (id = 1)
);

insert into public.settings (id, orders_open)
values (1, true)
on conflict (id) do nothing;

-- 2) RLS
alter table public.settings enable row level security;

-- 손님 화면이 "지금 주문 받는 중인지" 읽어야 함
drop policy if exists "anon can read settings" on public.settings;
create policy "anon can read settings"
  on public.settings
  for select
  to anon
  using (true);

-- 바리스타 화면이 스위치를 켜고 끌 수 있어야 함
drop policy if exists "anon can update settings" on public.settings;
create policy "anon can update settings"
  on public.settings
  for update
  to anon
  using (true)
  with check (true);

-- orders 테이블과 같은 방식으로, 바꿀 수 있는 컬럼을 제한합니다.
revoke update on public.settings from anon;
grant update (orders_open, updated_at) on public.settings to anon;
grant select on public.settings to anon;

-- insert/delete 정책은 만들지 않았으므로 anon은 줄을 추가하거나 지울 수 없습니다.

-- 3) 주문 마감을 DB에서도 강제
-- 손님이 페이지를 열어둔 채로 마감되면, 화면만 막아서는 주문이 들어올 수 있습니다.
-- 그래서 "주문 받는 중일 때만 insert 허용"을 정책 자체에 넣습니다.
drop policy if exists "anon can insert orders" on public.orders;
create policy "anon can insert orders"
  on public.orders
  for insert
  to anon
  with check ((select orders_open from public.settings where id = 1));

-- 4) Realtime: 스위치를 켜고 끄면 손님 화면이 즉시 반응하도록
alter publication supabase_realtime add table public.settings;
