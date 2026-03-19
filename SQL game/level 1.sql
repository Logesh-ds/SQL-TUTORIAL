DROP DATABASE IF EXISTS SQUID_GAME;

CREATE DATABASE if NOT EXISTS SQUID_GAME;

use SQUID_GAME;

CREATE TABLE players (
id INT,
first_name VARCHAR(50),
last_name VARCHAR(50),	
age	SMALLINT ,
status	VARCHAR(20),
debt BIGINT,
vice VARCHAR(100) , 
has_close_family BOOLEAN
);

INSERT INTO players (id,first_name ,last_name,	age	,status, debt ,vice , has_close_family)
VALUES  (1,	'Luigi','Mangione',	27,	'alive',	3930975804,	'Healthcare',	false),
		(2,	'Seokjin',	'Nam'	,68,	'alive',	684587725,	'Negative thinking',	false),
		(3  ,'Chiho	Dae',	54,	'alive',	983907316,	'Gossiping'	,true),
		(4	,'Joonho',	'Choi',	53	,'alive',	1926314889,   'Procrastination',	false),
		(5	,'Seokjin',	'Jung',	23,	'alive',   1853575930,	'Bad discipline',	false),
		(6	,'Taehyung',	'Yu',	84,	'alive',	1262497885,	'Procrastination',	false),
		(7	,'Yong-sik',	'Park',	32,	'alive',	800000000,	'Gambling',	true),
		(8	,'Hyejin',	'Bi',	35,	'alive',	1213517404,	'Overeating',	false),
		(9	,'Jian',	'Shin',	20,  'alive',	768884262,	'Overeating'	,false),
		(10	,'Harin',	'Kang',	23,	'alive',	1170204113,	'Screen addiction',	false),
		(11	,'Harin',	'Choi',	37,	'dead',	1001282738,	'Negative thinking',	false),
		(12	,'Jian',	'Bi',	31,	'alive',	1507095186,	'Procrastination',	false),
		(13	,'Kyungsoo',	'Lee',	44,	'alive',	1348612834,	'Impulsiveness',	true),
		(14	,'Kyungsoo',	'Bi',	27,	'alive',	477604041,	'Smoking',	false),
		(15	,'Iseo',	'Dae',	32,	'alive',	1245211809,	'Bad', 'discipline',	false),
		(16	,'Chiho',	'Bi',	66,	'dead',	441138770,	'Bad', 'discipline',	true),
		(17	,'Taehyung',	'Yu',	71,	'alive',	864049939,	'Smoking',	true),
		(18	,'Arin',	'Han',	33,	'alive',	836990891,	'Road', 'rage',	true),
		(19	,'Jiwoo',	'Oh',	52,	'alive',	433382411,	'Negative', 'thinking',	true),
		(20	,'Sua',	'Han',	61,	'alive',	786951272,	'Screen', 'addiction',	false);