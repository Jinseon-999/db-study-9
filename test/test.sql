1) 급여가 2000 을 초과하는 사원의 사원명, 급여, 부서이름 조회

select 
	e.ename 사원명,
	e.sal 급여,
	d.dname 부서이름
from emp e
JOIN dept d
	ON e.deptno = d.deptno
where sal > 2000;

2) 급여가 1000이상 3000이하인 사원의 사원명, 급여, 급여등급을 조회

select 
	e.ename 사원명,
	e.sal 급여,
	s.grade 급여등급
from emp e
JOIN salgrade s
	ON e.sal BETWEEN s.losal ANd s.hisal
where sal > 1000 AND sal <= 3000;


3) 입사일이 빠른 순으로 사원명, 입사일, 부서이름을 출력

select
	e.ename 사원명, 
	e.hiredate 입사일,
	d.dname 부서이름
from emp e
Join dept d
	ON e.deptno = d.deptno
order by hiredate;


4) 급여등급이 3 이상인 사원만 사원명, 부서이름, 급여, 급여등급을 급여기준 내림차순으로 정렬

select
	e.ename 사원명,
	d.dname 부서이름,
	e.sal 급여,
	s.grade 급여등급	
from emp e
JOIN dept d
	ON e.deptno = d.deptno
JOIN salgrade s
	ON e.sal BETWEEN s.losal ANd s.hisal
where grade >= 3 
order by sal DESC;

5) 각 부서별 평균급여보다 높은 사원만 사원명, 부서이름, 급여, 평균급여를
   부서이름 오름차순, 급여 내림차순으로 정렬

SELECT
    e.ename 사원명,
    d.dname 부서이름,
    e.sal 급여,
    (SELECT AVG(sal)
        FROM emp
        WHERE deptno = e.deptno) 평균급여
FROM emp e
JOIN dept d
    ON e.deptno = d.deptno
WHERE e.sal > (
    SELECT AVG(sal)
    FROM emp
    WHERE deptno = e.deptno)
ORDER BY d.dname, e.sal DESC;

