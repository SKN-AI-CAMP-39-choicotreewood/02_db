    -- select 컬럼명 (5)  -- 필수
    -- from 테이블 (1)  -- 필수
    -- where 조건절(필터링) (2)
    -- group by 그룹핑 (3)
    -- having 조건절(그룹핑에 대해 필터링) (4)
    -- order by 정렬기준 (6)
    -- limit 행수제한 (7)


use employeedb;



-- 5
-- 부서코드가 NULL인 직원의 사원번호, 직원명, 부서코드를 조회하세요.
-- 사원번호가 큰 순서로 정렬하세요.
select *
from employee;

select emp_id, emp_name, DEPT_CODE
from employee
where DEPT_CODE is NULL
order by emp_id desc;



-- 6
-- 직원명이 ‘전’으로 시작하고
-- 급여가 2,000,000원 이상 4,000,000원 이하인 직원의
-- 사원번호, 직원명, 급여를 조회하세요.
-- 사원번호가 작은 순서로 정렬하세요.

select emp_id, emp_name, salary
from employee
where
    emp_name like '전%'
    and salary between 2000000 and 4000000
order by emp_id asc;



-- 7
-- 급여가 2,000,000원 이하이거나 부서코드가 D8인 직원의
-- 사원번호, 직원명, 부서코드, 급여를 조회하세요.
-- 급여가 낮은 순서로 정렬하고,
-- 급여가 같으면 사원번호가 큰 직원을 먼저 표시하세요.

select emp_id, emp_name, dept_code, salary
from employee
where
    salary <= 2000000 or dept_code = 'D8'
order by
    salary asc,
    emp_id desc;



-- 8
-- 부서가 배정된 재직 직원 중
-- 부서코드가 `D1`, `D5`, `D6`에 해당하지 않고,
-- 급여가 2,400,000원 이상 4,000,000원 이하인 직원의
-- 사원번호, 직원명, 부서코드, 급여를 조회하세요.
-- 사원번호가 작은 순서로 정렬하세요.
-- 재직 직원의 `ENT_YN` 값은 `N`입니다.

select emp_id, emp_name, dept_code, salary
from employee
where
    dept_code not in ('D1', 'D5', 'D6')
    and salary between 2400000 and 4000000
    and ent_yn = 'N'
order by emp_id asc;


-- 9
-- 부서코드가 `D5` 또는 `D8`인 직원 중
-- 보너스율이 등록된 직원의
-- 사원번호, 직원명, 부서코드, 보너스율을 조회하세요.
-- 보너스율이 높은 순서로 정렬하고,
-- 보너스율이 같으면 사원번호가 작은 직원을 먼저 표시하세요.
-- 두 부서 조건은 `OR`로 묶으세요.
select * from employee;

select emp_id, emp_name, dept_code, BONUS
from employee
where bonus is not null and
    (dept_code = 'D5' or dept_code = 'D8')
order by
    bonus desc,
    emp_id asc;







