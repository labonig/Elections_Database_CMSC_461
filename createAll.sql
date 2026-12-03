SET SQL_SAFE_UPDATES = 0;
CREATE DATABASE IF NOT EXISTS wonderland;
USE wonderland;

/* ----------------
	CREATE TABLES
------------------- */

CREATE TABLE IF NOT EXISTS poll
	(poll_name				CHAR(4), 
	 question			TINYTEXT,
     start_datetime		DATETIME DEFAULT NOW(),
     end_datetime		DATETIME DEFAULT NOW(),
	 PRIMARY KEY (poll_name)
	);

CREATE TABLE IF NOT EXISTS folk
	(pid				DECIMAL(16), 
	 primary_phone		DECIMAL(10),
	 secondary_phone	DECIMAL(10),
	 first_name			VARCHAR(20) NOT NULL, 
	 last_name			VARCHAR(20) NOT NULL,
	 nickname			VARCHAR(10),
	 dob				DATE NOT NULL,
	 PRIMARY KEY (pid)
	);
    
CREATE TABLE IF NOT EXISTS elections_staff
	(pid	DECIMAL(16),
	 PRIMARY KEY (pid),
	 FOREIGN KEY (pid) REFERENCES folk(pid)
		ON UPDATE CASCADE
        ON DELETE CASCADE
	);

CREATE TABLE IF NOT EXISTS place
	(x				FLOAT,
	 y				FLOAT,
	 city			VARCHAR(20) NOT NULL,
     state			CHAR(2) NOT NULL,
     zipcode		CHAR(5) NOT NULL,
     street_name	VARCHAR(20) NOT NULL,
     street_num		INT NOT NULL,
	 PRIMARY KEY (x, y),
     UNIQUE(city, state, zipcode, street_name, street_num),
     CONSTRAINT zipcode_format CHECK (zipcode REGEXP '[0-9][0-9][0-9][0-9][0-9]')
	);

CREATE TABLE IF NOT EXISTS voting_center
	(acronym	CHAR(4), 
	 x			FLOAT, 
	 y			FLOAT,
	 PRIMARY KEY (acronym),
	 FOREIGN KEY (x, y) REFERENCES place(x, y),
     CONSTRAINT acronym_format CHECK (acronym REGEXP '[A-Z0-9][A-Z0-9][A-Z0-9][A-Z0-9]')
	);

CREATE TABLE IF NOT EXISTS register_to_vote_at
	(pid					DECIMAL(16), 
	 acronym				CHAR(4),
     poll_name				CHAR(4),
	 registration_date		DATE NOT NULL,
	 PRIMARY KEY (pid, acronym, poll_name),
     INDEX(pid, acronym, poll_name, registration_date),
	 FOREIGN KEY (pid) REFERENCES folk(pid),
	 FOREIGN KEY (acronym) REFERENCES voting_center(acronym)
		ON UPDATE CASCADE,
	FOREIGN KEY (poll_name) REFERENCES poll(poll_name)
		ON UPDATE CASCADE
	);

CREATE TABLE IF NOT EXISTS cast_ballot_for
	(poll_name		CHAR(4), 
	 folk_pid		DECIMAL(16),
     choice			ENUM('YES','NO','ABSTAIN'),
     ballot_date	DATE,
     ballot_time	TIME,
     vc_id			CHAR(4),
	 PRIMARY KEY (poll_name, folk_pid),
     INDEX(folk_pid, vc_id, poll_name, ballot_date),
     FOREIGN KEY (folk_pid, vc_id, poll_name, ballot_date) 
		REFERENCES register_to_vote_at(pid, acronym, poll_name, registration_date)
	);
    
CREATE TABLE IF NOT EXISTS clerk
	(pid	DECIMAL(16),
	 PRIMARY KEY (pid),
	 FOREIGN KEY (pid) REFERENCES elections_staff(pid)
	);
    
CREATE TABLE IF NOT EXISTS monitor
	(pid	DECIMAL(16),
	 PRIMARY KEY (pid),
	 FOREIGN KEY (pid) REFERENCES elections_staff(pid)
	);

CREATE TABLE IF NOT EXISTS emails
	(pid			DECIMAL(16), 
	 email_addr		VARCHAR(30),
	 PRIMARY KEY (pid, email_addr),
	 FOREIGN KEY (pid) REFERENCES folk(pid)
		ON UPDATE CASCADE
	);

CREATE TABLE IF NOT EXISTS far_from
	(start_x	FLOAT,
	 start_y	FLOAT,
	 end_x		FLOAT,
	 end_y		FLOAT,
	 PRIMARY KEY (start_x, start_y, end_x, end_y),
     FOREIGN KEY(start_x, start_y) REFERENCES place(x, y),
     FOREIGN KEY(end_x, end_y) REFERENCES place(x, y)
	);

CREATE TABLE IF NOT EXISTS offers
	(vc_id		CHAR(4), 
	 poll_name	CHAR(4),
	 PRIMARY KEY (vc_id, poll_name),
	 FOREIGN KEY (vc_id) REFERENCES voting_center(acronym),
     FOREIGN KEY (poll_name) REFERENCES poll(poll_name)
	);

CREATE TABLE IF NOT EXISTS operating_periods
	(vc_id				CHAR(4), 
	 start_datetime		DATETIME DEFAULT NOW(), 
	 end_datetime		DATETIME DEFAULT NOW(), 
	 PRIMARY KEY (vc_id, start_datetime, end_datetime),
	 FOREIGN KEY (vc_id) REFERENCES voting_center(acronym)
	);
    
CREATE TABLE IF NOT EXISTS residence
	(x	FLOAT, 
	 y	FLOAT,
	 PRIMARY KEY (x, y),
     FOREIGN KEY (x, y) REFERENCES place(x, y)
	);
    
CREATE TABLE IF NOT EXISTS reside_at
	(pid	DECIMAL(16), 
	 x		FLOAT, 
	 y		FLOAT,
	 PRIMARY KEY (pid, x, y),
	 FOREIGN KEY (pid) REFERENCES folk(pid),
     FOREIGN KEY (x, y) REFERENCES residence(x, y)
	);
    
CREATE TABLE IF NOT EXISTS work_at
	(folk_pid	DECIMAL(16), 
	 vc_id		CHAR(4),
	 PRIMARY KEY (folk_pid, vc_id),
	 FOREIGN KEY (folk_pid) REFERENCES folk(pid),
	 FOREIGN KEY (vc_id) REFERENCES voting_center(acronym)     
	);
    
/* -------------------------------------
	CREATE FUNCTIONS/VIEWS/TRIGGERS
---------------------------------------- */    

-- Function that counts the number of YES/NO/ABSTAIN ballots for a given poll over a single voting center
DELIMITER $$
CREATE FUNCTION IF NOT EXISTS count_ballot_type_one_vc(	poll_name CHAR(4), 
											vc_id CHAR(4),
											ballot_type ENUM('YES','NO','ABSTAIN')
										)
	RETURNS INTEGER
    CONTAINS SQL READS SQL DATA
BEGIN
	DECLARE ballot_count INTEGER;
    SELECT COUNT(*) INTO ballot_count 
    FROM cast_ballot_for 
    WHERE poll_name = cast_ballot_for.poll_name AND
            vc_id = cast_ballot_for.vc_id AND
			choice=ballot_type;
    RETURN ballot_count;
END $$
DELIMITER ;

-- Function that counts the number of YES/NO/ABSTAIN ballots for a given poll over all voting centers
DELIMITER $$
CREATE FUNCTION IF NOT EXISTS count_ballot_type_all_vc(poll_name CHAR(4), ballot_type ENUM('YES','NO','ABSTAIN'))
	RETURNS INTEGER
    CONTAINS SQL READS SQL DATA
BEGIN
	DECLARE ballot_count INTEGER;
    SELECT COUNT(*) INTO ballot_count 
    FROM cast_ballot_for 
    WHERE choice=ballot_type AND
			poll_name = cast_ballot_for.poll_name;
    RETURN ballot_count;
END $$
DELIMITER ;

-- Function that calculates the result of a poll ("YES", "NO", or "DRAW") in one voting center
DELIMITER $$
CREATE FUNCTION IF NOT EXISTS calc_poll_result_one_vc(poll_name CHAR(4), vc_id CHAR(4))
	RETURNS VARCHAR(4)
	CONTAINS SQL READS SQL DATA
BEGIN
	DECLARE result VARCHAR(4);
    DECLARE yes_count INTEGER;
    DECLARE no_count INTEGER;
    
    SELECT count_ballot_type_one_vc(poll_name, vc_id, 'YES') INTO yes_count;
    SELECT count_ballot_type_one_vc(poll_name, vc_id, 'NO') INTO no_count;    
    
	IF(yes_count > no_count)
		THEN SET result = 'YES';
	ELSEIF(yes_count < no_count)
		THEN SET result = 'NO';
	ELSE SET result = 'DRAW';
	END IF;
    RETURN result;
END $$
DELIMITER ; 

-- Function that calculates the result of a poll ("YES", "NO", or "DRAW") over all voting centers
DELIMITER $$
CREATE FUNCTION IF NOT EXISTS calc_poll_result_overall(poll_name CHAR(4))
	RETURNS VARCHAR(4)
	CONTAINS SQL READS SQL DATA
BEGIN
	DECLARE result VARCHAR(4);
    DECLARE yes_count INTEGER;
    DECLARE no_count INTEGER;
    
    SELECT count_ballot_type_all_vc(poll_name, 'YES') INTO yes_count;
    SELECT count_ballot_type_all_vc(poll_name, 'NO') INTO no_count;    
    
	IF(yes_count > no_count)
		THEN SET result = 'YES';
	ELSEIF(yes_count < no_count)
		THEN SET result = 'NO';
	ELSE SET result = 'DRAW';
	END IF;
    RETURN result;
END $$
DELIMITER ; 

-- Define a View to display the results of a poll for all of wonderland
CREATE OR REPLACE VIEW poll_results AS 
  SELECT poll_name, 
		 calc_poll_result_overall(poll_name) AS result
  FROM poll;
  
  
-- Define a function for calculating the distance between two places in miles (pythagorean thm)
DELIMITER $$
CREATE FUNCTION IF NOT EXISTS calc_distance(start_x FLOAT, start_y FLOAT, end_x FLOAT, end_y FLOAT)
  RETURNS FLOAT
  CONTAINS SQL READS SQL DATA
BEGIN
  DECLARE dist FLOAT;
  SELECT SQRT(POW((end_x - start_x),2) + POW((end_y  - start_y),2)) INTO dist;
  RETURN dist;
END $$
DELIMITER ; 
  
-- function that returns a full address
DELIMITER $$
CREATE FUNCTION IF NOT EXISTS format_address(street_num INT, street_name VARCHAR(20), city VARCHAR(20), state CHAR(2), zipcode CHAR(5))
	RETURNS VARCHAR(60)
	CONTAINS SQL READS SQL DATA
BEGIN
	DECLARE address VARCHAR(60);
	SELECT CONCAT(street_num, ' ', street_name, ', ', city, ', ', state, ' ', zipcode) INTO address
	FROM place
	WHERE place.street_num=street_num AND
			place.street_name=street_name AND
            place.city=city AND
			place.state=state AND
            place.zipcode=zipcode;
	RETURN address;
END $$
DELIMITER ; 
  
-- Create a view to display the distances between places
-- CREATE OR REPLACE VIEW distance(start, end, distance) AS 
CREATE OR REPLACE VIEW distance AS 
  SELECT format_address(S.street_num , S.street_name, S.city, S.state, S.zipcode) AS start_location,
		 format_address(E.street_num , E.street_name, E.city, E.state, E.zipcode) AS end_location,
         calc_distance(start_x, start_y, end_x, end_y) AS distance
  FROM (SELECT * FROM place WHERE (place.x, place.y) IN (SELECT start_x, start_y FROM far_from)) AS S,
	   (SELECT * FROM place WHERE (place.x, place.y) IN (SELECT end_x, end_y FROM far_from)) AS E,
       far_from;
  

-- A poll may be modified if only if no one has cast ballots (votes) for it. 
DELIMITER $$
CREATE TRIGGER modify_poll
BEFORE UPDATE ON poll
FOR EACH ROW
BEGIN
	IF (OLD.poll_name IN (SELECT poll_name FROM cast_ballot_for)) THEN
		SIGNAL SQLSTATE '40001' 
		SET MESSAGE_TEXT = "Error: Can not modify poll, ballots have already been cast for it";
    END IF;
END $$
DELIMITER ;

-- A poll may not be deleted if it has already been registered for.
DELIMITER $$
CREATE TRIGGER delete_poll
BEFORE DELETE ON poll
FOR EACH ROW
BEGIN
	IF (OLD.poll_name IN (SELECT poll_name FROM register_to_vote_at)) THEN
		SIGNAL SQLSTATE '40002' 
		SET MESSAGE_TEXT = "Error: Can not delete poll, voters have already registered for it";
    END IF;
END $$
DELIMITER ;

-- A folk can register to vote at a center on a date if and only if:
-- 1. that date is contained within an availabe operating period at that center
-- 2. the poll they are registering for is available
DELIMITER $$
CREATE TRIGGER check_registration_date
BEFORE INSERT ON register_to_vote_at
FOR EACH ROW
BEGIN
    IF (
		SELECT COUNT(*) 
		FROM (
				SELECT start_datetime, end_datetime
				FROM operating_periods
				WHERE NEW.acronym = vc_id and 
					DATEDIFF(NEW.registration_date, start_datetime) >= 0 and
					DATEDIFF(NEW.registration_date, end_datetime) <= 0
			 ) AS valid_operating_periods
		) = 0
	THEN
		SIGNAL SQLSTATE '40003' 
		SET MESSAGE_TEXT = "Error: Registration date is not contained within a valid voting center operation period.";
    END IF;
    IF (
		SELECT COUNT(*) 
		FROM (SELECT start_datetime, end_datetime
			  FROM poll
			  WHERE NEW.poll_name = poll_name AND
                    DATEDIFF(NEW.registration_date, start_datetime) >= 0 AND
                    DATEDIFF(NEW.registration_date, end_datetime) <= 0)
			  AS valid_availability_periods
		) = 0
	THEN
		SIGNAL SQLSTATE '40004' 
		SET MESSAGE_TEXT = "Error: Registration date is not contained within a valid poll availability period.";
    END IF;
END $$
DELIMITER ;

-- If a new voting center is being inserted, check that it has not already been labeled a residence
DELIMITER $$
CREATE TRIGGER check_vc_not_residence
BEFORE INSERT ON voting_center
FOR EACH ROW
BEGIN
    IF ((NEW.x, NEW.y) IN (SELECT x,y FROM residence))
	THEN
		SIGNAL SQLSTATE '40005' 
		SET MESSAGE_TEXT = "Error: Can not insert voting center, this location is labeled as a residence.";
    END IF;
END $$
DELIMITER ;

-- If a new residence is being inserted, check that it has not already been labeled a voting center
DELIMITER $$
CREATE TRIGGER check_residence_not_vc
BEFORE INSERT ON residence
FOR EACH ROW
BEGIN
    IF ((NEW.x, NEW.y) IN (SELECT x,y FROM voting_center))
	THEN
		SIGNAL SQLSTATE '40006' 
		SET MESSAGE_TEXT = "Error: Can not insert residence, this location is labeled as a voting_center.";
    END IF;
END $$
DELIMITER ;

-- Cast ballots can not be updated by anyone
DELIMITER $$
CREATE TRIGGER prevent_update_ballot
BEFORE UPDATE ON cast_ballot_for
FOR EACH ROW
BEGIN
	SIGNAL SQLSTATE '40007'
    SET MESSAGE_TEXT = 'Error: Can not update an already cast ballot. Delete and re-insert the ballot instead.';
END $$
DELIMITER ;

