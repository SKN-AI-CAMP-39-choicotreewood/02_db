    -- select 컬럼명 (5)  -- 필수
    -- from 테이블 (1)  -- 필수
    -- where 조건절(필터링) (2)
    -- group by 그룹핑 (3)
    -- having 조건절(그룹핑에 대해 필터링) (4)
    -- order by 정렬기준 (6)
    -- limit 행수제한 (7)


use menudb;



-- 1
-- 상위 카테고리 코드가 null이 아닌 카테고리의 카테고리 코드와 카테고리명을 출력하세요. 
-- 단, 카테고리명을 기준으로 내림차순 정렬하여 출력하세요.

select category_code, category_name
from tbl_category
where ref_category_code is not null
order by category_name desc;



-- 2
-- 메뉴명에 '밥'이 포함되고,
-- 가격이 20,000원 이상 30,000원 이하인 메뉴의 메뉴명과 가격을 출력하세요.

select menu_name, menu_price
from tbl_menu
where
    menu_price between 20000 and 30000
    and menu_name like '%밥%';


-- 3
-- 가격이 10,000원 미만이거나,
-- 메뉴명에 김치가 포함되는 메뉴의 모든 컬럼을 출력하세요.
-- 단, 가격을 기준으로 오름차순 정렬하고,
-- 추가로 메뉴명을 기준으로 내림차순 정렬하여 출력하세요.

select *
from tbl_menu
where
    menu_price < 10000
    or menu_name like '%김치%'
order by
    menu_price asc,
    menu_name desc;



-- 4
-- Q1에서 출력한 카테고리명 결과를 참고하여,
-- category_code	category_name
-- 4	한식
-- 7	퓨전
-- 8	커피
-- 9	쥬스
-- 5	중식
-- 6	일식
-- 2	음료
-- 1	식사
-- 12	서양
-- 3	디저트
-- 11	동양
-- 10	기타
-- 카테고리가 기타(10), 쥬스(9), 커피(8)에 해당하지 않는 메뉴 중
-- 메뉴 가격이 13,000원인 메뉴의 모든 컬럼을 출력하세요.
-- 단, 주문이 불가능한 상품은 출력하지 않습니다.

select *
from tbl_menu
where
    category_code != 10
    and category_code != 9
    and category_code != 8
    and menu_price = 13000
    and orderable_status != 'N';



