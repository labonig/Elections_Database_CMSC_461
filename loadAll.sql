SET SQL_SAFE_UPDATES = 0;

-- Clear out any existing data
DELETE FROM cast_ballot_for;
DELETE FROM register_to_vote_at;
DELETE FROM clerk;
DELETE FROM monitor;
DELETE FROM elections_staff;
DELETE FROM emails;
DELETE FROM far_from;
DELETE FROM offers;
DELETE FROM operating_periods;
DELETE FROM poll;
DELETE FROM reside_at;
DELETE FROM residence;
DELETE FROM work_at;
DELETE FROM voting_center;
DELETE FROM place;
DELETE FROM folk;

-- Load starting data (as per the functional requirements)
-- Needs AT LEAST:
-- 12 folk (pid, phone1, phone2, fname, lname, nickname, dob)
INSERT INTO folk VALUES (0000000000000001, 1111111111, NULL, 'Anthony', 'Ramos', 'Tony', '1946-06-04');
INSERT INTO folk VALUES (0000000000000002, 2222222222, NULL, 'Brigitte', 'Renard', NULL, '1960-10-12');
INSERT INTO folk VALUES (0000000000000003, 3333333333, NULL, 'Chandra', 'Gupta', NULL, '1966-12-21');
INSERT INTO folk VALUES (0000000000000004, 4444444444, NULL, 'Daisuke', 'Kuroda', NULL, '1970-08-22');
INSERT INTO folk VALUES (0000000000000005, 5555555555, NULL, 'Eliseo', 'De Laurentis', NULL, '1974-10-03');
INSERT INTO folk VALUES (0000000000000006, 6666666666, NULL, 'Fabian', 'Decker', NULL, '1977-12-25');
INSERT INTO folk VALUES (0000000000000007, 7777777777, NULL, 'Gabriella', 'Terzi', 'Gabi', '1981-08-22');
INSERT INTO folk VALUES (0000000000000008, 8888888888, NULL, 'Habib', 'Najjar', NULL, '1986-06-17');
INSERT INTO folk VALUES (0000000000000009, 9999999999, NULL, 'Iacob', 'Grigore', NULL, '1994-10-18');
INSERT INTO folk VALUES (0000000000000010, 1010101010, NULL, 'Jimin', 'Park', NULL, '1995-10-13');
INSERT INTO folk VALUES (0000000000000011, 1100110011, NULL, 'Katarina', 'Brankovic', NULL, '1999-03-24');
INSERT INTO folk VALUES (0000000000000012, 1212121212, NULL, 'Layla', 'Abdel', NULL, '2001-01-25');
INSERT INTO folk VALUES (0000000000000013, 1313131313, NULL, 'Mark', 'Antony', NULL, '2003-01-14');
INSERT INTO folk VALUES (0000000000000014, 1414141414, NULL, 'Naomi', 'Rose', NULL, '2003-05-22');
INSERT INTO folk VALUES (0000000000000015, 1515151515, NULL, 'Ophelia', 'Galanis', NULL, '2004-06-13');
INSERT INTO folk VALUES (0000000000000016, 1616161616, NULL, 'Phoebe', 'Dubose', NULL, '2004-12-8');
INSERT INTO folk VALUES (0000000000000017, 1717171717, NULL, 'Qi', 'Lien', NULL, '2005-01-03');
INSERT INTO folk VALUES (0000000000000018, 1818181818, NULL, 'Rhonda', 'Ivanov', NULL, '2005-03-09');
INSERT INTO folk VALUES (0000000000000019, 1919191919, NULL, 'Sebille', 'Lefebvre', NULL, '2006-07-02');
INSERT INTO folk VALUES (0000000000000020, 2020202020, NULL, 'Tracie', 'Miller', NULL, '2006-07-21');
INSERT INTO folk VALUES (0000000000000021, 2121212121, NULL, 'Uriel', 'Ackerman', NULL, '2006-09-30');
INSERT INTO folk VALUES (0000000000000022, 2200220022, NULL, 'Valery', 'Kozlov', NULL, '2007-01-18');
INSERT INTO folk VALUES (0000000000000023, 2323232323, NULL, 'William', 'Fletcher', 'Will', '2007-02-04');
INSERT INTO folk VALUES (0000000000000024, 2424242424, NULL, 'Ximena', 'Marrero', NULL, '2007-05-12');
INSERT INTO folk VALUES (0000000000000025, 2525252525, NULL, 'Yuliya', 'Petrov', NULL, '2007-08-08');
INSERT INTO folk VALUES (0000000000000026, 2626262626, NULL, 'Zina', 'Bogdanov', NULL, '2007-08-08');

-- emails(pid, email_addr)
INSERT INTO emails VALUES
(0000000000000001, 'aramos@gmail.com'),
(0000000000000002, 'brigitte.renard@gmail.com'),
(0000000000000003, 'cgupta@gmail.com'),
(0000000000000003, 'cgupta@yahoo.com'),
(0000000000000004, 'dkuro1@gmail.com'),
(0000000000000005, 'eli_dl@gmail.com'),
(0000000000000005, 'eliseo.dl@yahoo.com'),
(0000000000000006, 'decker22@gmail.com'),
(0000000000000007, 'gabby_t@gmail.com'),
(0000000000000008, 'habbibn1@gmail.com'),
(0000000000000009, 'igrigore@gmail.com'),
(00000000000000010, 'pjimin@gmail.com'),
(00000000000000010, 'puppykitty@hotmail.com'),
(00000000000000011, 'katarina.brankovic@hotmail.com'),
(00000000000000012, 'laylaA@hotmail.com'),
(00000000000000013, 'mark-antony@gmail.com'),
(00000000000000013, 'mark.antony@hotmail.com');

-- 6 staff (pid) <-- from existing folk
INSERT INTO elections_staff VALUES (0000000000000001);
INSERT INTO elections_staff VALUES (0000000000000002);
INSERT INTO elections_staff VALUES (0000000000000003);
INSERT INTO elections_staff VALUES (0000000000000004);
INSERT INTO elections_staff VALUES (0000000000000005);
INSERT INTO elections_staff VALUES (0000000000000006);

INSERT INTO clerk VALUES
(0000000000000001),
(0000000000000002),
(0000000000000003);

INSERT INTO monitor VALUES
(0000000000000004),
(0000000000000005),
(0000000000000006);

-- -----------------------------------------
-- START OF PLACE
-- -----------------------------------------

-- 6 places, distributed among 2 cities and 2 states.
-- place (x, y, city, state, zipcode, street_name, street_num)
-- INSERT INTO place VALUES(0, 0, 'Megapolis', 'MP', '00000', 'Origin', 0000);

INSERT INTO place VALUES 
(5, 35, 'Edmond', 'OK', '73034', 'Ottis Street', 1001),

(7, 42, 'Edmond', 'OK', '73034', 'Musgrave Street', 1001),

(12, 24, 'Edmond', 'OK', '73034', 'Ruckman Road', 1001),
(12.5, 24, 'Edmond', 'OK', '73034', 'Ruckman Road', 1002),

(8, 35, 'Broken Arrow', 'OK', '74011', 'Philli Lane', 1001);

INSERT INTO place VALUES 
(-119, 36, 'Fresno', 'CA', '93710', 'Maple Avenue', 1001),
(-119.5, 36, 'Fresno', 'CA', '93710', 'Maple Avenue', 1002),

(-140, 52, 'Fresno', 'CA', '93721', 'Heritage Road', 1001),
(-140.5, 52, 'Fresno', 'CA', '93721', 'Heritage Road', 1002),
(-141, 52, 'Fresno', 'CA', '93721', 'Heritage Road', 1003),

(-125, 14, 'Fresno', 'CA', '93721', 'Richards Avenue', 1001),
(-125.5, 14, 'Fresno', 'CA', '93721', 'Richards Avenue', 1002),
(-126, 14, 'Fresno', 'CA', '93721', 'Richards Avenue', 1003),

(-121, 39, 'Chico', 'CA', '95926', 'Riverwood Drive', 1001),
(-121.5, 39, 'Chico', 'CA', '95926', 'Riverwood Drive', 1002);

INSERT INTO place VALUES 
(60, 28, 'Orlando', 'FL', '32808', 'Barnes Street', 1001),
(60.5, 28, 'Orlando', 'FL', '32808', 'Barnes Street', 1002),

(81, 25, 'De Bary', 'FL', '32713', 'Spirit Drive', 1001),
(81.5, 25, 'De Bary', 'FL', '32713', 'Spirit Drive', 1002),

(73, 20, 'Miami', 'FL', '33176', 'Trails End Road', 1001),
(73.5, 20, 'Miami', 'FL', '33176', 'Trails End Road', 1002),
(74, 20, 'Miami', 'FL', '33176', 'Trails End Road', 1003);

INSERT INTO place VALUES 
(-89, 10, 'Mountain Home', 'TX', '78058', 'Parrish Avenue', 1001),
(-74, 40, 'Bernardsville', 'NJ', '07924', 'Caynor Circle', 1001),
(-122, 47, 'Seattle', 'WA', '98101', 'Chipmunk Lane', 1001);

-- -----------------------------------------
-- END OF PLACE
-- -----------------------------------------

-- -----------------------------------------
-- START OF RESIDENCE
-- -----------------------------------------

-- residence(x,y)
INSERT INTO residence VALUES
(7, 42),		-- 1001 Musgrave Street, Edmond, OK
(12, 24),		-- 1001 Ruckman Road, Edmond, OK
(12.5, 24),		-- 1002 Ruckman Road, Edmond, OK
(8, 35),		-- 1001 Philli Lane, Broken Arrow, OK

(-119.5, 36),	-- 1002 Maple Avenue, Fresno, CA
(-140, 52),		-- 1001 Heritage Road, Fresno, CA
(-140.5, 52),	-- 1002 Heritage Road, Fresno, CA
(-141, 52),		-- 1003 Heritage Road, Fresno, CA
(-125, 14),		-- 1001 Richards Avenue, Fresno, CA
(-125.5, 14),	-- 1002 Richards Avenue, Fresno, CA
(-121, 39),		-- 1001 Riverwood Drive, Chico, CA
(-121.5, 39),	-- 1002 Riverwood Drive, Chico, CA

(60.5, 28),		-- 1002 Barnes Street, Orlando, FL
(81, 25),		-- 1001 Spirit Drive, De Bary, FL
(81.5, 25),		-- 1002 Spirit Drive, De Bary, FL
(73, 20),		-- 1001 Trails End Road, Miami, FL
(73.5, 20),		-- 1002 Trails End Road, Miami, FL
(74, 20);		-- 1003 Trails End Road, Miami, FL

-- -----------------------------------------
-- END OF RESIDENCE
-- -----------------------------------------

-- -----------------------------------------
-- START OF RESIDE_AT
-- -----------------------------------------

-- reside_at(pid,x,y)
INSERT INTO reside_at VALUES
(0000000000000001, 7, 42),	-- Anthony Ramos, 1001 Musgrave Street, Edmond, OK
(0000000000000002, 12, 24),	-- Brigitte Renard, Ruckman Road, Edmond, OK
(0000000000000003, 8, 35),	-- Chandra Gupta, Philli Lane, Broken Arrow, OK
(0000000000000004, 8, 35),	-- Daisuke Kuroda, Philli Lane, Broken Arrow, OK

(0000000000000005, -119.5, 36),	-- Eliseo De Laurentis, 1002 Maple Avenue, Fresno, CA
(0000000000000006, -140, 52),	-- Fabian Decker, 1001 Heritage Road, Fresno, CA
(0000000000000007, -140.5, 52),	-- Gabriella Terzi, 1002 Heritage Road, Fresno, CA
(0000000000000008, -141, 52),	-- Habib Najjar, 1003 Heritage Road, Fresno, CA
(0000000000000009, -125, 14),	-- Iacob Grigore, 1001 Richards Avenue, Fresno, CA
(0000000000000010, -125.5, 14),	-- Jimin Park, 1002 Richards Avenue, Fresno, CA
(0000000000000011, -121, 39),	-- Katarina Brankovic, 1001 Riverwood Drive, Chico, CA
(0000000000000012, -121.5, 39),	-- Layla Abdel, 1002 Riverwood Drive, Chico, CA

(0000000000000013, 60.5, 28),	-- Mark Antony, 1002 Barnes Street, Orlando, FL
(0000000000000014, 60.5, 28),	-- Naomi Rose, 1002 Barnes Street, Orlando, FL
(0000000000000015, 60.5, 28),	-- Ophelia Galanis, 1002 Barnes Street, Orlando, FL
(0000000000000016, 81, 25),		-- Phoebe Dubose, 1001 Spirit Drive, De Bary, FL
(0000000000000017, 81, 25),		-- Qi Lien, 1001 Spirit Drive, De Bary, FL
(0000000000000018, 73, 20);		-- Rhonda Ivanov, 1001 Trails End Road, Miami, FL

-- -----------------------------------------
-- END OF RESIDE_AT
-- -----------------------------------------

-- ---------------------------------------------------
-- START OF VOTING_CENTER AND OPERATING_PERIODS
-- ---------------------------------------------------

-- 3 voting centers, each with 4 operating periods
-- voting_center(acronym, x, y)
-- operating_periods(vc_id, start_datetime, end_datetime)
INSERT INTO voting_center VALUES ('MO0N', 5, 35); -- 1001 Ottis Street, Edmond, OK
INSERT INTO operating_periods VALUES ('MO0N', '2025-09-01 08:00:00', '2025-09-14 22:00:00');
INSERT INTO operating_periods VALUES ('MO0N', '2025-09-22 08:00:00', '2025-10-06 22:00:00');
INSERT INTO operating_periods VALUES ('MO0N', '2025-10-13 08:00:00', '2025-10-26 22:00:00');
INSERT INTO operating_periods VALUES ('MO0N', '2025-11-03 08:00:00', '2025-11-16 22:00:00');

INSERT INTO voting_center VALUES ('ST4R', -119, 36); -- 1001 Maple Avenue, Fresno, CA
INSERT INTO operating_periods VALUES ('ST4R', '2025-09-08 07:00:00', '2025-09-21 21:00:00');
INSERT INTO operating_periods VALUES ('ST4R', '2025-09-29 07:00:00', '2025-10-12 21:00:00');
INSERT INTO operating_periods VALUES ('ST4R', '2025-10-20 07:00:00', '2025-11-02 21:00:00');
INSERT INTO operating_periods VALUES ('ST4R', '2025-11-10 07:00:00', '2025-11-23 21:00:00');

INSERT INTO voting_center VALUES ('EX01', -126, 14); -- 1003 Richards Avenue, Fresno, CA
INSERT INTO operating_periods VALUES ('EX01', '2025-09-08 07:00:00', '2025-09-21 21:00:00');

INSERT INTO voting_center VALUES ('RA1N', 60, 28); -- 1001 Barnes Street, Orlando, FL
INSERT INTO operating_periods VALUES ('RA1N', '2025-09-15 06:00:00', '2025-09-28 20:00:00');
INSERT INTO operating_periods VALUES ('RA1N', '2025-10-06 06:00:00', '2025-10-19 20:00:00');
INSERT INTO operating_periods VALUES ('RA1N', '2025-10-27 06:00:00', '2025-11-09 20:00:00');
INSERT INTO operating_periods VALUES ('RA1N', '2025-11-17 06:00:00', '2025-11-30 20:00:00');

INSERT INTO voting_center VALUES ('L4T3', -122, 47); -- 1001 Chipmunk Lane, Seattle, WA

-- ---------------------------------------------------
-- END OF VOTING_CENTER AND OPERATING_PERIODS
-- ---------------------------------------------------

-- -----------------------------------------
-- START OF POLLS
-- -----------------------------------------

-- 4 polls
-- poll(name, question, start_datetime, end_datetime)
INSERT INTO poll VALUES ('ABCD', 'Question 1', '2025-09-01 10:00:00', '2025-09-30 16:00:00');
INSERT INTO poll VALUES ('EFGH', 'Question 2', '2025-10-01 10:00:00', '2025-10-31 16:00:00');
INSERT INTO poll VALUES ('IJKL', 'Question 3', '2025-11-01 10:00:00', '2025-11-30 16:00:00');
INSERT INTO poll VALUES ('MNOP', 'Question 4', '2025-12-01 10:00:00', '2025-12-31 16:00:00');

-- -----------------------------------------
-- END OF POLLS
-- -----------------------------------------

-- -----------------------------------------
-- START OF REGISTER_TO_VOTE_AT
-- -----------------------------------------

-- 24 voting registrations, distributed among 3 polls, 3 centers, and 2 months
-- register_to_vote_at(pid, acronym, poll_name, date)
-- -----------------------------------------
-- Poll: ABCD
-- VC: MO0N
INSERT INTO register_to_vote_at VALUES(0000000000000001, 'MO0N', 'ABCD', '2025-09-01');
INSERT INTO register_to_vote_at VALUES(0000000000000002, 'MO0N', 'ABCD', '2025-09-02');
INSERT INTO register_to_vote_at VALUES(0000000000000003, 'MO0N', 'ABCD', '2025-09-03');
INSERT INTO register_to_vote_at VALUES(0000000000000004, 'MO0N', 'ABCD', '2025-09-04');

-- VC: ST4R
INSERT INTO register_to_vote_at VALUES(0000000000000005, 'ST4R', 'ABCD', '2025-09-08');
INSERT INTO register_to_vote_at VALUES(0000000000000006, 'ST4R', 'ABCD', '2025-09-09');
INSERT INTO register_to_vote_at VALUES(0000000000000007, 'ST4R', 'ABCD', '2025-09-10');
INSERT INTO register_to_vote_at VALUES(0000000000000008, 'ST4R', 'ABCD', '2025-09-11');
INSERT INTO register_to_vote_at VALUES(0000000000000009, 'ST4R', 'ABCD', '2025-09-12');
INSERT INTO register_to_vote_at VALUES(0000000000000010, 'ST4R', 'ABCD', '2025-09-13');
INSERT INTO register_to_vote_at VALUES(0000000000000011, 'ST4R', 'ABCD', '2025-09-14');
INSERT INTO register_to_vote_at VALUES(0000000000000012, 'ST4R', 'ABCD', '2025-09-15');

-- VC: EX01
INSERT INTO register_to_vote_at VALUES(0000000000000008, 'EX01', 'ABCD', '2025-09-17');
INSERT INTO register_to_vote_at VALUES(0000000000000010, 'EX01', 'ABCD', '2025-09-20');

-- VC: RA1N
INSERT INTO register_to_vote_at VALUES(0000000000000013, 'RA1N', 'ABCD', '2025-09-15');
INSERT INTO register_to_vote_at VALUES(0000000000000014, 'RA1N', 'ABCD', '2025-09-16');
INSERT INTO register_to_vote_at VALUES(0000000000000015, 'RA1N', 'ABCD', '2025-09-17');
INSERT INTO register_to_vote_at VALUES(0000000000000016, 'RA1N', 'ABCD', '2025-09-18');
INSERT INTO register_to_vote_at VALUES(0000000000000017, 'RA1N', 'ABCD', '2025-09-19');
INSERT INTO register_to_vote_at VALUES(0000000000000018, 'RA1N', 'ABCD', '2025-09-20');

-- -----------------------------------------

-- Poll: EFGH
-- VC: MO0N
INSERT INTO register_to_vote_at VALUES(0000000000000001, 'MO0N', 'EFGH', '2025-10-01');

-- VC: ST4R
INSERT INTO register_to_vote_at VALUES(0000000000000005, 'ST4R', 'EFGH', '2025-10-01');

-- VC: RA1N
INSERT INTO register_to_vote_at VALUES(0000000000000013, 'RA1N', 'EFGH', '2025-10-06');

-- -----------------------------------------

-- Poll: IJKL
-- VC: MO0N
INSERT INTO register_to_vote_at VALUES(0000000000000001, 'MO0N', 'IJKL', '2025-11-03');
INSERT INTO register_to_vote_at VALUES(0000000000000002, 'MO0N', 'IJKL', '2025-11-04');

-- VC: ST4R
INSERT INTO register_to_vote_at VALUES(0000000000000005, 'ST4R', 'IJKL', '2025-11-01');

-- VC: RA1N
INSERT INTO register_to_vote_at VALUES(0000000000000013, 'RA1N', 'IJKL', '2025-11-01');
INSERT INTO register_to_vote_at VALUES(0000000000000014, 'RA1N', 'IJKL', '2025-11-02');
INSERT INTO register_to_vote_at VALUES(0000000000000015, 'RA1N', 'IJKL', '2025-11-03');
INSERT INTO register_to_vote_at VALUES(0000000000000016, 'RA1N', 'IJKL', '2025-11-04');
INSERT INTO register_to_vote_at VALUES(0000000000000017, 'RA1N', 'IJKL', '2025-11-05');
INSERT INTO register_to_vote_at VALUES(0000000000000018, 'RA1N', 'IJKL', '2025-11-06');

-- -----------------------------------------
-- END OF REGISTER_TO_VOTE_AT
-- -----------------------------------------

-- -----------------------------------------
-- START OF CAST_BALLOT_FOR
-- -----------------------------------------

-- at least 18 cast ballots, distributed among 2 polls
-- cast_ballot_for(poll_name, folk_pid, choice, date, time, vc_id)
-- -----------------------------------------
-- Poll: ABCD
-- VC: MO0N
INSERT INTO cast_ballot_for VALUES('ABCD', 0000000000000001, 'YES', '2025-09-01', '10:00:00', 'MO0N');
INSERT INTO cast_ballot_for VALUES('ABCD', 0000000000000002, 'NO', '2025-09-02', '11:00:00', 'MO0N');
INSERT INTO cast_ballot_for VALUES('ABCD', 0000000000000003, 'YES', '2025-09-03', '12:00:00', 'MO0N');
INSERT INTO cast_ballot_for VALUES('ABCD', 0000000000000004, 'NO', '2025-09-04', '13:00:00', 'MO0N');

-- VC: ST4R
INSERT INTO cast_ballot_for VALUES('ABCD', 0000000000000005, 'NO', '2025-09-08', '14:00:00', 'ST4R');
INSERT INTO cast_ballot_for VALUES('ABCD', 0000000000000006, 'YES', '2025-09-09', '15:00:00', 'ST4R');
INSERT INTO cast_ballot_for VALUES('ABCD', 0000000000000007, 'YES', '2025-09-10', '15:00:00', 'ST4R');
INSERT INTO cast_ballot_for VALUES('ABCD', 0000000000000008, 'NO', '2025-09-11', '16:00:00', 'ST4R');
INSERT INTO cast_ballot_for VALUES('ABCD', 0000000000000009, 'NO', '2025-09-12', '16:00:00', 'ST4R');
INSERT INTO cast_ballot_for VALUES('ABCD', 0000000000000010, 'YES', '2025-09-13', '17:00:00', 'ST4R');
INSERT INTO cast_ballot_for VALUES('ABCD', 0000000000000011, 'YES', '2025-09-14', '17:00:00', 'ST4R');
INSERT INTO cast_ballot_for VALUES('ABCD', 0000000000000012, 'NO', '2025-09-15', '17:00:00', 'ST4R');

-- VC: RA1N
INSERT INTO cast_ballot_for VALUES('ABCD', 0000000000000013, 'YES', '2025-09-15', '08:00:00', 'RA1N');
INSERT INTO cast_ballot_for VALUES('ABCD', 0000000000000014, 'YES', '2025-09-16', '09:00:00', 'RA1N');
INSERT INTO cast_ballot_for VALUES('ABCD', 0000000000000015, 'YES', '2025-09-17', '10:00:00', 'RA1N');
INSERT INTO cast_ballot_for VALUES('ABCD', 0000000000000016, 'NO', '2025-09-18', '11:00:00', 'RA1N');
INSERT INTO cast_ballot_for VALUES('ABCD', 0000000000000017, 'NO', '2025-09-19', '11:00:00', 'RA1N');
INSERT INTO cast_ballot_for VALUES('ABCD', 0000000000000018, 'NO', '2025-09-20', '11:00:00', 'RA1N');

-- -----------------------------------------

-- Poll: EFGH
-- VC: MO0N
INSERT INTO cast_ballot_for VALUES('EFGH', 0000000000000001, 'NO', '2025-10-01', '17:00:00', 'MO0N');

-- VC: ST4R
INSERT INTO cast_ballot_for VALUES('EFGH', 0000000000000005, 'NO', '2025-10-01', '14:00:00', 'ST4R');

-- VC: RA1N
INSERT INTO cast_ballot_for VALUES('EFGH', 0000000000000013, 'NO', '2025-10-06', '07:00:00', 'RA1N');

-- -----------------------------------------

-- Poll: IJKL
-- VC: MO0N
INSERT INTO cast_ballot_for VALUES('IJKL', 0000000000000001, 'YES', '2025-11-03', '12:00:00', 'MO0N');
INSERT INTO cast_ballot_for VALUES('IJKL', 0000000000000002, 'YES', '2025-11-04', '12:00:00', 'MO0N');

-- VC: ST4R
INSERT INTO cast_ballot_for VALUES('IJKL', 0000000000000005, 'YES', '2025-11-01', '12:00:00', 'ST4R');

-- VC: RA1N
INSERT INTO cast_ballot_for VALUES('IJKL', 0000000000000013, 'YES', '2025-11-01', '12:00:00', 'RA1N');
INSERT INTO cast_ballot_for VALUES('IJKL', 0000000000000014, 'YES', '2025-11-02', '12:00:00', 'RA1N');
INSERT INTO cast_ballot_for VALUES('IJKL', 0000000000000015, 'YES', '2025-11-03', '12:00:00', 'RA1N');
INSERT INTO cast_ballot_for VALUES('IJKL', 0000000000000016, 'YES', '2025-11-04', '12:00:00', 'RA1N');
INSERT INTO cast_ballot_for VALUES('IJKL', 0000000000000017, 'YES', '2025-11-05', '12:00:00', 'RA1N');
INSERT INTO cast_ballot_for VALUES('IJKL', 0000000000000018, 'YES', '2025-11-06', '12:00:00', 'RA1N');

-- -----------------------------------------
-- END OF CAST_BALLOT_FOR
-- -----------------------------------------

