CREATE DATABASE CODETRIBE;
use codetribe;

CREATE TABLE trainees(
firstname varchar(50),
lastname varchar(50)
) ;
Show tables;
 
 
insert into codetribers(firstname, lastname) values("Abdura", "David"), ("fff"  , "ttyt" );
select *from codetribers;

insert into trainees(firstname, lastname) values("Laila", "Catherine");

insert into trainees(firstname, lastname) values("Naasira", "Kaleb");

insert into trainees(firstname, lastname) values("Lauren-Lee", "Diegaardt");


alter table students rename to codetribers;
alter table codetribers add column Email char(100);
alter table codetribers add column gender char(100);

set SQL_SAFE_UPDATES=0;

update  codetribers set firstname="lauren" where  lastname = "Catherine";

delete codetribers where firstname="fff";
