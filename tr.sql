-- 1. 백업테이블 생성
use cookdb;
drop table buytbl;
create table backup_usertbl(
    userID char(8) not null,
    userName varchar(10) NOT NULL,
    birthYear int NOT NULL,
    addr char(2) NOT NULL,
    mobile1 char(3),
    mobile2 char(8),
    height smallint,
    mDate date,
    modType char(2),
    modDate date,
    modUser varchar(256)
);
-- 2.update를 사용한 트리거 생성
DROP TRIGGER IF EXISTS backUserTBL_UpdateTrg;
DELIMITER //
CREATE TRIGGER backUserTBL_UpdateTrg
    AFTER UPDATE
    ON userTBL
    FOR EACH ROW
BEGIN
    INSERT INTO backup_userTBL VALUES (
        OLD.userID, OLD.userName, OLD.birthYear, OLD.addr,
        OLD.mobile1, OLD.mobile2, OLD.height, OLD.mDate,
        '수정',
        CURDATE(),
        CURRENT_USER()
    );
END //
DELIMITER ;
-- 3.delete를 사용한 트리거 생성
DROP TRIGGER IF EXISTS backUserTBL_DeleteTrg;
DELIMITER //
CREATE TRIGGER backUserTBL_DeleteTrg
    AFTER DELETE
    ON userTBL
    FOR EACH ROW
BEGIN
    INSERT INTO backup_userTBL VALUES (
        OLD.userID, OLD.userName, OLD.birthYear, OLD.addr,
        OLD.mobile1, OLD.mobile2, OLD.height, OLD.mDate,
        '삭제',
        CURDATE(),
        CURRENT_USER()
    );
END //
DELIMITER ;
-- 4-1 트리거 동작확인(수정시)
UPDATE userTBL SET addr = '제주' WHERE userID = 'KJD';
-- 4-2 트리거 동작확인(삭제시)
DELETE FROM userTBL WHERE height >= 180;
-- 4-3 결과확인
SELECT * FROM backup_usertbl;
