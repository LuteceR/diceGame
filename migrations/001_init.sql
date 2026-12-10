CREATE TABLE IF NOT EXISTS gameusers (
    gameusersID INT PRIMARY KEY,
    nickname VARCHAR(32) NOT NULL UNIQUE,
    description VARCHAR(128),
    avatar int CHECK (avatar >= 0 AND avatar <= 255)
);

CREATE TABLE IF NOT EXISTS dices (
    dicesID INT PRIMARY KEY,
    name VARCHAR(64) NOT NULL,
    description VARCHAR(256) NOT NULL,
    probofone FLOAT NOT NULL,
    proboftwo FLOAT NOT NULL,
    probofthree FLOAT NOT NULL,
    proboffour FLOAT NOT NULL,
    proboffive FLOAT NOT NULL,
    probofsix FLOAT NOT NULL

    CONSTRAINT probValidate CHECK(
        probofone + proboftwo + probofthree + 
        proboffour + proboffive + probofsix = 1)
);


CREATE TABLE IF NOT EXISTS games (
    gamesID INT PRIMARY KEY,
    startedAt date NOT NULL,
    endedAt date NOT NULL,
    winnedID int NOT NULL,
    loserID int NOT NULL,

    FOREIGN KEY (winnedID) REFERENCES gameusers(gameusersID),
    FOREIGN KEY (loserID) REFERENCES gameusers(gameusersID),

    CONSTRAINT datevalidate CHECK(
        endedat > startedAt
    ) 
);

