-- MULTI-LINE comment

/* This is
multiline
comment */

use College;

/* multi-line comment usage */
select * from Students;

select * from Students;   /* multi-line comment usage */

-- will return id, marks columns
select id, /* name, branch, */ marks
from Students;

-- will return id, marks columns
select id,
/*
name,
branch,
*/
marks
from Students;
