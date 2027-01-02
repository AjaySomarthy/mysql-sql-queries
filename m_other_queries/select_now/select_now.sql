-- SELECT NOW() usage

-- select now() returning YYYY-MM-DD HH:MM:SS
select now();

-- select now() returning YYYYMMDDHHMMSS
select now() + 0;

-- select now() returning includes milliseconds
select now(3);

-- select now() returning includes microseconds
select now(6);
