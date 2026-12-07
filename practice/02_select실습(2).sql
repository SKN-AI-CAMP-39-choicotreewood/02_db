    -- select 컬럼명 (5)  -- 필수
    -- from 테이블 (1)  -- 필수
    -- where 조건절(필터링) (2)
    -- group by 그룹핑 (3)
    -- having 조건절(그룹핑에 대해 필터링) (4)
    -- order by 정렬기준 (6)
    -- limit 행수제한 (7)

use employeedb;

-- 1 
-- 재직 중이고 휴대폰 마지막 자리가 2인 직원 중
-- 입사일이 가장 최근인 직원 3명의 사원번호, 직원명, 전화번호, 입사일, 퇴직여부를 출력하세요.

select *
from employee;

select emp_id, emp_name, phone, hire_date, ent_yn
from employee
where phone like '%2' and ent_yn = 'N'
order by hire_date desc
limit 3;


-- 2
-- 재직 중인 ‘대리’들의 직원명, 직급명, 급여, 사원번호, 이메일, 전화번호, 입사일을 출력하세요.
-- 단, 급여를 기준으로 내림차순 출력하세요.

select emp_name, job_code, emp_id, email, phone, hire_date
from employee
where job_code = 'j6' and ent_yn = 'n'
order by SALARY desc;




