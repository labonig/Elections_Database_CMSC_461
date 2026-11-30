-- B. QUERIES/REPORTS:

/*
	1. List the name, city, and email (any single email suffices) of all folks.
*/

-- Derive a table with one email per folk
-- Join:
-- 1) folks with their homes
-- 2) homes to their full information as places (including city)
-- 3) folks with their single email
-- Return the name, city, and email of each folk

-- NOTE: Folks without a residence and/or email will be displayed with NULL values

DROP PROCEDURE IF EXISTS B1;
DELIMITER $$
CREATE PROCEDURE B1()
CONTAINS SQL READS SQL DATA
BEGIN
	WITH first_email(pid, email) AS	
		(	
			SELECT pid, MIN(email_addr)
			FROM emails
			GROUP BY pid
		)
    SELECT CONCAT(first_name, ' ', last_name) AS full_name, 
			city,
            email 
	FROM folk NATURAL LEFT OUTER JOIN first_email
			NATURAL LEFT OUTER JOIN reside_at
			NATURAL LEFT OUTER JOIN place;		
END $$
DELIMITER ;

CALL B1();

-- ------------------------------------------------------------------------------------------

/*
	2. List the city, state, and the number of residents of each city in Wonderland
	(skip cities with no residents) in decreasing order of number of residents.
*/

DROP PROCEDURE IF EXISTS B2;
DELIMITER $$
CREATE PROCEDURE B2()
CONTAINS SQL READS SQL DATA
BEGIN
	SELECT city, state, COUNT(pid) as num_residents
	FROM place NATURAL JOIN reside_at
	GROUP BY state, city
	ORDER BY num_residents DESC;
END $$
DELIMITER ;

CALL B2();

-- ------------------------------------------------------------------------------------------

/*
	3. List each center together with its number of currently registered folks (include
	states with no inhabited places) in increasing alphabetical order of their zipcode.
*/

-- join voting centers to their full information as places (including zipcode)
-- join voting centers to voter registrations
-- count the number of registrations for each voting center
-- Return the name of each voting center, the number of folks registered there, and the zipcode

DROP PROCEDURE IF EXISTS B3;
DELIMITER $$
CREATE PROCEDURE B3()
CONTAINS SQL READS SQL DATA
BEGIN
	SELECT acronym AS voting_center, 
			COUNT(DISTINCT pid) AS num_registrations, 
            zipcode
	FROM voting_center NATURAL JOIN place
			NATURAL LEFT JOIN register_to_vote_at
	GROUP BY acronym
	ORDER BY zipcode ASC;
END $$
DELIMITER ;

CALL B3();

-- ------------------------------------------------------------------------------------------

/*
	4. Find the distinct identifiers and names of folks registered at a given voting
	center within a given time period.
*/

-- join voter registrations with the the folks who made them (including their name)
-- filter the registrations to only include records with the given voting center
-- filter the registrations to only include records with a registration date between the given start date and end date

SET @vc := 'MO0N';
SET @start_date := '2025-09-01';
SET @end_date := '2025-10-13';

DROP PROCEDURE IF EXISTS B4;
DELIMITER $$
CREATE PROCEDURE B4(IN start_date DATE, IN end_date DATE, IN vc_id CHAR(4))
CONTAINS SQL READS SQL DATA
BEGIN
	SELECT DISTINCT pid,
			CONCAT(first_name, ' ', last_name) as full_name,
            GROUP_CONCAT(registration_date ORDER BY registration_date ASC SEPARATOR ', ') AS registration_dates
	FROM register_to_vote_at NATURAL JOIN folk
	WHERE acronym = vc_id AND
			registration_date BETWEEN start_date AND end_date
	GROUP BY pid;
END $$
DELIMITER ;

CALL B4(@start_date, @end_date, @vc);

-- ------------------------------------------------------------------------------------------

/*
	5. Find for a given month, the number of unique registrations at any voting
	center which is within 3 miles from the center of Megapolis, except for voting
	centers in a given (exclusion) list of voting centers.
*/

-- find voting centers within 3 miles of the center of Megapolis
-- filter out the exclusion list
-- find all registrations at those voting centers where the registration date is within the given month
-- Count the rows

SET @radius := 45;
SET @given_month := 10;
-- SET @exclusion_list;



-- ------------------------------------------------------------------------------------------

/*
	6. Find the most popular voting center(s) (in terms of total number of
	registrations) in a given time period among those in a given city.
*/

-- find all voting centers  in a given city
-- count the number of registrations at each voting center within a given time period
-- return the max count

SET @date_start = '2025-09-08';
SET @date_end = '2025-09-15';
SET @city = 'Fresno';

DROP PROCEDURE IF EXISTS B6;
DELIMITER $$
CREATE PROCEDURE B6(IN start_date DATE, IN end_date DATE, IN in_city VARCHAR(20))
CONTAINS SQL READS SQL DATA
BEGIN
	SELECT acronym AS vc_name, 
			COUNT(*) AS num_registrations
	FROM register_to_vote_at NATURAL RIGHT OUTER JOIN voting_center NATURAL JOIN place
	WHERE city = in_city AND
			datediff(registration_date, start_date) >= 0 AND
			datediff(registration_date, end_date) <= 0
	GROUP BY acronym
	ORDER BY num_registrations DESC;
END $$
DELIMITER ;

CALL B6(@date_start, @date_end, @city);

-- ------------------------------------------------------------------------------------------

-- 7. Find the unique folk that have valid registrations with every voting center in a
-- given state.

-- count the number of voting centers in a state
-- filter voting registrations to the ones in that state 
-- group the filtered registrations by folk
-- count the number of registrations with distinct voting center acronyms
-- if that number matches the number of voting centers in the state, then that folk has a valid registration with every voting center

SET @state = 'CA';

DROP PROCEDURE IF EXISTS B7;
DELIMITER $$
CREATE PROCEDURE B7(IN in_state CHAR(2))
CONTAINS SQL READS SQL DATA
BEGIN
	WITH vcs_in_state AS
		(
		SELECT acronym
		FROM voting_center NATURAL JOIN place
		WHERE state = in_state
		),
		num_vcs_in_state AS
		(
		SELECT COUNT(*)
		FROM vcs_in_state
		),
		num_vcs_registered_per_folk AS
		(
		SELECT pid, 
				COUNT(DISTINCT acronym) AS num_vcs_registered
		FROM register_to_vote_at NATURAL JOIN vcs_in_state
		GROUP BY pid
		)
	SELECT pid
	FROM num_vcs_registered_per_folk
	WHERE num_vcs_registered IN (SELECT * 
								FROM num_vcs_in_state);
END $$
DELIMITER ;

CALL B7(@state);

-- ------------------------------------------------------------------------------------------

/*
	8. Find folks that registered at a voting center that is farther away than the voting
	center closest to their residence (break ties alphabetically by center’s acronym).
*/

-- For each folk find the closest voting center
-- Check if that folk has a registration at a different voting center


-- ------------------------------------------------------------------------------------------

/*
	9. Write a SQL function that returns the acronym of the voting center closest to
	the residence of a given folk among those whose operating period(s) contain a
	given date (return NULL if no such center exists; break ties at alphabetically
	by acronym).
*/

-- filter voting centers to only include ones which have an operating period that includes the given date
-- calculate the distance between the given folk's residence and the remaining voting centers
-- Return the acronym of the voting center with the min distance

SET @folk_pid = 0000000000000008;
SET @date1 = '2025-01-08';	-- closest voting center should be NULL since none of them are operating on this date
SET @date2 = '2025-09-17';	-- closest voting center should be ST4R


DROP FUNCTION IF EXISTS B9;
DELIMITER $$
CREATE FUNCTION B9(in_date DATE, in_pid DECIMAL(16))
	RETURNS CHAR(4)
	CONTAINS SQL READS SQL DATA
BEGIN
	DECLARE result CHAR(4);
    
	WITH vcs(acronym, x, y) AS
		(
		SELECT acronym, x, y
		FROM operating_periods JOIN voting_center ON acronym = vc_id
		WHERE in_date BETWEEN CAST(start_datetime AS DATE) AND CAST(end_datetime AS DATE)
		),
		house(x, y) AS 
		(
		SELECT x, y
		FROM reside_at 
		WHERE pid = in_pid
		),
        closest_vc AS 
        (
		SELECT acronym,
				calc_distance(house.x, house.y, vcs.x, vcs.y) AS distance
		FROM house, vcs
		ORDER BY distance ASC, acronym ASC
		LIMIT 1
		)
	SELECT acronym FROM closest_vc INTO result;
    RETURN result;
END $$
DELIMITER ; 

DROP PROCEDURE IF EXISTS B9;
DELIMITER $$
CREATE PROCEDURE B9(IN in_date DATE, IN in_pid DECIMAL(16))
CONTAINS SQL READS SQL DATA
BEGIN
	SELECT in_date AS registration_date, 
			in_pid AS pid,
			B9(in_date, in_pid) AS closest_vc;
END $$
DELIMITER ;

CALL B9(@date1, @folk_pid);
CALL B9(@date2, @folk_pid);

-- ------------------------------------------------------------------------------------------

/*
	10. For a given poll, construct a cross-tabulation of voting centers (acronym) as
	rows, unique poll answers (options) as columns, and cells indicating number of cast
    ballots at the row’s center with the column’s option.
*/

SET @poll = 'IJKL';

DROP PROCEDURE IF EXISTS B10;
DELIMITER $$
CREATE PROCEDURE B10(IN poll CHAR(4))
CONTAINS SQL READS SQL DATA
BEGIN
SELECT acronym AS vc_id, 
		count_ballot_type_one_vc(poll, acronym , 'YES') AS YES,
        count_ballot_type_one_vc(poll, acronym ,'NO') AS NO,
        count_ballot_type_one_vc(poll, acronym ,'ABSTAIN') AS ABSTAIN
FROM voting_center;
END $$
DELIMITER ;

CALL B10(@poll);

