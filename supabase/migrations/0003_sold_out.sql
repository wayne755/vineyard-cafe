-- 메뉴별 품절(Sold out) 스위치
-- Supabase 대시보드 > SQL Editor 에서 이 파일 전체를 붙여넣고 실행하세요.
--
-- 바리스타 화면에서 메뉴를 품절로 표시하면, 손님 화면에서 그 메뉴만 주문할 수 없게 됩니다.
-- 품절 목록은 menu.js의 id(예: "matcha")로 저장합니다.

-- 1) settings 테이블에 품절 목록 컬럼 추가
alter table public.settings
  add column if not exists sold_out text[] not null default '{}';

-- 바리스타 화면(anon)이 품절 목록을 바꿀 수 있도록
grant update (sold_out) on public.settings to anon;

-- 2) 품절 메뉴가 들어간 주문은 DB에서도 거절
-- 손님이 페이지를 열어둔 사이 품절되면 화면만 막아서는 주문이 들어올 수 있으므로
-- 주문 마감 여부와 함께 정책에서 확인합니다.
drop policy if exists "anon can insert orders" on public.orders;
create policy "anon can insert orders"
  on public.orders
  for insert
  to anon
  with check (
    (select orders_open from public.settings where id = 1)
    and not exists (
      select 1
      from jsonb_array_elements(items) as it, public.settings as s
      where s.id = 1 and it->>'id' = any (s.sold_out)
    )
  );
