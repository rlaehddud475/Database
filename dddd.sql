Use Cookdb;
ALTER TABLE usertbl add grade varchar(5);
DROP PROCEDURE IF EXISTS gradeProc;
DELIMITER $$
CREATE PROCEDURE gradeProc()
BEGIN
    DECLARE id VARCHAR(10);
    DECLARE hap BIGINT;
    DECLARE userGrade CHAR(5);
    DECLARE endOfRow BOOLEAN DEFAULT FALSE;
    DECLARE userCuror CURSOR FOR
        SELECT U.userid, sum(price*amount)
        FROM buyTBL B
            RIGHT OUTER JOIN userTBL U
            ON B.userid = U.userid
        GROUP BY U.userid, U.userName;
    DECLARE CONTINUE HANDLER
        FOR NOT FOUND SET endOfRow = TRUE;
    OPEN userCuror;
    grade_loop: LOOP
        FETCH userCuror INTO id, hap;
        IF endOfRow THEN
            LEAVE grade_loop;
        END IF;
        CASE
            WHEN (hap >= 1500) THEN SET userGrade = '최우수고객';
            WHEN (hap >= 1000) THEN SET userGrade = '우수고객';
            WHEN (hap >= 1) THEN SET userGrade = '일반고객';
            ELSE SET userGrade = '유령고객';
        END CASE;
        UPDATE userTBL SET grade = userGrade WHERE userID = id;
    END LOOP grade_loop;

    CLOSE userCuror;
END $$
DELIMITER ;





Call gradeProc();

select * from usertbl;