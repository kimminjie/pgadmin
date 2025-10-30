select * from stadium;
select * from schedule;
select * from team;
select * from player;

-- 001. 전체 축구팀 목록을 팀이름 오름차순으로 출력하시오
select team_name from team order by team_name collate "C" asc;
-> select t.team_name from team t order by t.team_name asc;

-- 002. 플레이어의 포지션 종류를 나열하시오. 단 중복은 제거하고, 포지션이 없으면 빈공간으로 두시오
select distinct
	coalesce(position,'') as position from player;
-> select distinct
	coalesce(position,'') aposition from player; 

-- 003. 플레이어의 포지션 종류를 나열하시오. 단 중복은 제거하고, 포지션이 없으면 '신입' 으로 기재하시오
select distinct coalesce(position,'신입') as position from player;
->select distinct position from player
-- 004. 수원팀에서 골키퍼(GK)의 이름을 모두 출력하시오. 단 수원팀 ID는 K02 입니다.
SELECT player_name FROM player WHERE team_id = 'K02' AND position = 'GK';
->select player_name 
-- 005. 수원팀에서 성이 고씨이고 키가 170 이상인 선수를 출력하시오. 단 수원팀 ID는 K02 입니다.
SELECT * FROM player WHERE team_id = 'K02' and player_name LIKE '고__' AND height >= 170;
->
-- 005-1. 수원팀의 ID 는 ?
select team_id from team where region_name = '수원';
->
-- 005-2. 수원팀에서 성이 고씨이고 키가 170 이상인 선수를 출력하시오. (서브쿼리)
SELECT player_name FROM player WHERE team_id = (select team_id from team where region_name = '수원') and player_name LIKE '고__' AND height >= 170;
->
-- 문제 6
-- 다음 조건을 만족하는 선수명단을 출력하시오
-- 소속팀이 삼성블루윙즈이거나
-- 드래곤즈에 소속된 선수들이어야 하고,
-- 포지션이 미드필더(MF:Midfielder)이어야 한다.
-- 키는 170 센티미터 이상이고 180 이하여야 한다.
select region_name, team_id
from team
where()

-- SQL_TEST_006
-- 수원팀(ID: K02) 선수들 이름,
-- 키와 몸무게 리스트 (단위 cm 와 kg  삽입)
-- 키와 몸무게가 없으면 "0" 표시
-- 키 내림차순
select player_name, 
	coalesce(height, '0') || 'cm' height, coalesce(weight,'0') || 'kg' weight
from team t join player p using (team_id) where t.region_name in ('수원') order by height desc;

-- SQL_TEST_007
-- 수원팀(ID: K02) 선수들 이름,
-- 키와 몸무게 리스트 (단위 cm 와 kg  삽입)
-- 키와 몸무게가 없으면 "0" 표시
-- BMI지수
-- 키 내림차순
select player_name, 
	coalesce(height, 0) || 'cm' height, coalesce(weight, 0) || 'kg' weight, 
	round(weight::numeric / POWER(height::numeric / 100.0, 2), 2) bmi
from player where team_id = 'K02' order by height desc;

select player_name,
	coalesce(height, 0) || 'cm' height, coalesce(weight, 0) || 'kg' weight,
case
	when height is null or weight is null then 0
	else round(weight / power(height / 100.0, 2), 1)
end as BMI
from player where team_id = (select team_id from team where region_name in ('수원'))
order by height desc;

--SQL_TEST_008
-- 수원팀과 대전팀 선수들 중
-- 포지션이 GK 인 선수
-- 팀명, 사람명 오름차순
select t.team_name, p.player_name
from team t join player p using (team_id)
where t.region_name in ('수원', '대전')
  and p.position = 'GK'
order by t.team_name asc, p.player_name asc;

-- SQL_TEST_009
-- 수원팀(ID: K02) 과 대전팀(ID:  K10)선수들 중 이
-- 키가 180 이상 183 이하인 선수들
-- 키, 팀명, 사람명 오름차순
select p.height, t.team_name, p.player_name
from team t join player p using (team_id)
where t.region_name in ('수원', '대전') and height between 180 and 183 order by height asc, team_name asc, player_name asc;

-- SOCCER_SQL_010
-- 모든 선수들 중
-- 포지션을 배정받지 못한 선수들의 팀과  이름
-- 팀명, 사람명 오름차순
select t.team_name, p.player_name
from player p join team t using (team_id)
where p.position is NULL or p.position = '' order by team_name asc, player_name asc;

select
	(select t.team_name
	 from team t
	 where t.team_id = p.team_id) as team_name,
	 p.player_name
from player p
where p.position is null or p.position = ''
order by team_name asc, p.player_name asc;

select * from stadium;
select * from schedule;
select * from team;
select * from player;

-- SOCCER_SQL_011
-- 팀과 스타디움을 조인하여
-- 팀이름, 스타디움 이름 출력
-- 연고지가 없는 팀은 팀명만 나오고,
-- 스타디움은 20개 다 출력되고,
-- 스타디움을 왼쪽에 두고, 홈팀이 없으면 해당 팀명에 "홈팀이 없음"으로 출력하시오.
-- 참고로 팀은 총 15개임. 스타디움은 총 20개임.
select t.team_name, s.stadium_name
from team t join stadium s on t.team_id = s.hometeam_id
order by team_name collate "C" asc;

->select st.stadium_name 스타디움,
	coalesce(t.team_name,'홈팀이 없음') 팀명
from stadium st
left join team t on t.team_id = st.hometeam_id
order by t.team_name collate "ucs_basic";

-- SOCCER_SQL_012
-- 팀과 스타디움, 스케줄을 조인하여
-- 2012년 3월 17일에 열린 각 경기의
-- 팀이름, 스타디움, 어웨이팀 이름 출력
-- 다중테이블 join 을 찾아서 해결하시오.
select
    ht.team_name as home_team,
	s.stadium_name,
    at.team_name as away_team,
    sch.sche_date
from schedule sch
join stadium s
    on sch.stadium_id = s.stadium_id
join team ht
    on sch.hometeam_id = ht.team_id
join team at
    on sch.awayteam_id = at.team_id
where sch.sche_date = '2012-03-17'
order by ht.team_name asc;

->select
	ht.team_name 팀이름,
	s.stadium_name 스타디움,
    at.team_name 어웨이팀,
    				sch.sche_date 경기일자
from schedule sch
join stadium s
	using (stadium_id)
join team ht
	on sch.hometeam_id = ht.team_id
join team at
	on sch.awayteam_id = at.team_id
where sch.sche_date = '2012-03-17'
order by ht.team_name asc;

-- SOCCER_SQL_013
-- 2012년 3월 17일 경기에
-- 포항 스틸러스 소속 골키퍼(GK)
-- 선수, 포지션,팀명 (연고지포함),
-- 스타디움, 경기날짜를 구하시오
-- 연고지와 팀이름은 간격을 띄우시오
select 
    p.player_name as 선수,
    p.position as 포지션,
    CONCAT(t.region_name, ' ', t.team_name) as 팀명,
    s.stadium_name as 스타디움,
    sch.sche_date as 경기날짜
from player p
join team t
    on p.team_id = t.team_id
join schedule sch
    on t.team_id = sch.hometeam_id or t.team_id = sch.awayteam_id
join stadium s
    on sch.stadium_id = s.stadium_id
where t.team_name = '스틸러스'
  and p.position = 'GK'
  and sch.sche_date = '2012-03-17'
order by player_name asc;


-- SOCCER_SQL_014
-- 홈팀이 3점이상 차이로 승리한 경기의
-- 경기장 이름, 경기 일정
-- 홈팀 이름과 원정팀 이름을
-- 구하시오
SELECT 
    s.stadium_name AS 경기장,
    sch.sche_date AS 경기일정,
    th.team_name AS 홈팀,
    ta.team_name AS 원정팀
FROM schedule sch
JOIN stadium s
    ON sch.stadium_id = s.stadium_id
JOIN team th
    ON sch.hometeam_id = th.team_id
JOIN team ta
    ON sch.awayteam_id = ta.team_id
WHERE sch.home_score - sch.away_score >= 3;


-- SOCCER_SQL_015
-- STADIUM 에 등록된 운동장 중에서
-- 홈팀이 없는 경기장까지 전부 나오도록
-- 카운트 값은 20