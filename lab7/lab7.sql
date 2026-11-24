CREATE INDEX idx_lower_lastname
ON passengers(lower(last_name));

EXPLAIN ANALYZE
select *
from passengers
where lower(last_name) = 'irnis';


EXPLAIN ANALYZE
select *
from passengers
where last_name = 'Irnis';
