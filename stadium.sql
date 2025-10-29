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
	coalesce(position,'') position from player; 

-- 003. 플레이어의 포지션 종류를 나열하시오. 단 중복은 제거하고, 포지션이 없으면 '신입' 으로 기재하시오
select distinct
	coalesce(position,'신입') as position from player;
->select distinct
	coalesce(position,'신입') position from player order by position;

-- 004. 수원팀에서 골키퍼(GK)의 이름을 모두 출력하시오. 단 수원팀 ID는 K02 입니다.
SELECT player_name FROM player WHERE team_id = 'K02' AND position = 'GK';
->select player_name from player t where t.team_id = 'K02' and position = 'GK';

-- 004-1. 수원팀에서 골키퍼(GK)의 이름을 모두 출력하시오.
->select player_name from player p join team t on p.team_id = t.team_id where t.region_name = '수원' and p.position = 'GK';
->select player_name from player p where p.team_id = ( 
	select team_id from team where region_name = '수원') and p.position = 'GK';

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
where( )

-- SQL_TEST_006
-- 수원팀(ID: K02) 선수들 이름,
-- 키와 몸무게 리스트 (단위 cm 와 kg  삽입)
-- 키와 몸무게가 없으면 "0" 표시
-- 키 내림차순
select player_name, 
	coalesce(height, '0') || 'cm' height, coalesce(weight,'0') || 'kg' weight
from player where team_id = 'K02' order by height desc;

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

--SQL_TEST_008
-- 수원팀과 대전팀 선수들 중
-- 포지션이 GK 인 선수
-- 팀명, 사람명 오름차순
select t.region_name, p.player_name
from team t join player p using (team_id)
where t.region_name in ('수원', '대전')
  and p.position = 'GK'
order by t.region_name asc, p.player_name asc;

-- SQL_TEST_009
-- 수원팀(ID: K02) 과 대전팀(ID:  K10)선수들 중 이
-- 키가 180 이상 183 이하인 선수들
-- 키, 팀명, 사람명 오름차순
select height, t.team_name, p.player_name
from player p join team t using (team_id)
where team_id in ('K02', 'K10') and height between 180 and 183 order by height asc, team_name asc, player_name asc;

-- SOCCER_SQL_010
-- 모든 선수들 중
-- 포지션을 배정받지 못한 선수들의 팀과  이름
-- 팀명, 사람명 오름차순
select t.team_name, p.player_name from player p join team t using (team_id) where position is NULL order by team_name asc, player_name asc;