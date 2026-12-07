CREATE OR REPLACE FUNCTION update_baggage_date()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    NEW.update_at = CURRENT_DATE;
    RETURN NEW;
END;
$$;

CREATE TRIGGER baggage_update_trigger
BEFORE UPDATE ON baggage_check
FOR EACH ROW
EXECUTE FUNCTION update_baggage_date();





SELECT baggage_check_id, check_result, update_at
FROM baggage_check
WHERE baggage_check_id IN (5, 6, 7);




UPDATE baggage_check
SET check_result = 'Checked'
WHERE baggage_check_id = 5;

SELECT baggage_check_id, check_result, update_at
FROM baggage_check
WHERE baggage_check_id = 5;



UPDATE baggage_check
SET check_result = 'Checked'
WHERE baggage_check_id IN (6, 7);

SELECT baggage_check_id, check_result, update_at
FROM baggage_check
WHERE baggage_check_id IN (6, 7);









