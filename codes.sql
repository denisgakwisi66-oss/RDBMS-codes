CREATE TABLE Animals (
    Animal_ID VARCHAR(10) PRIMARY KEY,
    Animal_name VARCHAR(50),
    Gender VARCHAR(1),
    Year_of_arrival INT,
    Species_ID VARCHAR(10),
    Keeper_ID VARCHAR(10),
    Enclosure_ID VARCHAR(10),
    Diet_ID VARCHAR(10)
);

CREATE TABLE Species (
    Species_ID VARCHAR(10) PRIMARY KEY,
    Species_type VARCHAR(50),
    Species_group VARCHAR(50),
    Lifestyle VARCHAR(50),
    Conservation_Status VARCHAR(50)
);

CREATE TABLE Diet (
    Diet_ID VARCHAR(10) PRIMARY KEY,
    Diet_type VARCHAR(50),
    No_of_feeds_per_day INT
);

CREATE TABLE Keepers (
    Keeper_ID VARCHAR(10) PRIMARY KEY,
    Keeper_name VARCHAR(50),
    Keeper_DoB VARCHAR(10),
    Keeper_rank VARCHAR(50)
);

CREATE TABLE Enclosures (
    Enclosure_ID VARCHAR(10) PRIMARY KEY,
    Enclosure_type VARCHAR(50),
    Enclosure_location VARCHAR(50)
);

ALTER TABLE Animals
ADD FOREIGN KEY (Species_ID) REFERENCES Species(Species_ID),
ADD FOREIGN KEY (Keeper_ID) REFERENCES Keepers(Keeper_ID),
ADD FOREIGN KEY (Enclosure_ID) REFERENCES Enclosures(Enclosure_ID),
ADD FOREIGN KEY (Diet_ID) REFERENCES Diet(Diet_ID);
