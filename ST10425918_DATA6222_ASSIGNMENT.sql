USE ArtGallery;
 
-- STEP 1: Genre table: stores the description of each genre
CREATE TABLE Genre (
    GenreID     INT IDENTITY(1,1) PRIMARY KEY,
    Description VARCHAR(100) NOT NULL
);

 
-- Artist table
CREATE TABLE Artist (
    ArtistID INT IDENTITY(1,1) PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    Surname VARCHAR(50) NOT NULL
);
 

-- Artwork table: one Genre, one Artist per artwork
CREATE TABLE Artwork (
    ArtworkID INT IDENTITY(1,1) PRIMARY KEY,
    Title VARCHAR(150) NOT NULL,
    GenreID INT NOT NULL,
    ArtistID INT NOT NULL,
    FOREIGN KEY (GenreID) REFERENCES Genre(GenreID),
    FOREIGN KEY (ArtistID) REFERENCES Artist(ArtistID)
);
 

-- Exhibition table
CREATE TABLE Exhibition (
    ExhibitionID INT IDENTITY(1,1) PRIMARY KEY,
    Description VARCHAR(150) NOT NULL
);
 

-- Entry table: resolves the many-to-many link
-- between Artwork and Exhibition
CREATE TABLE Entry (
    EntryID INT IDENTITY(1,1) PRIMARY KEY,
    ArtworkID INT NOT NULL,
    ExhibitionID INT NOT NULL,
    FOREIGN KEY (ArtworkID) REFERENCES Artwork(ArtworkID),
    FOREIGN KEY (ExhibitionID) REFERENCES Exhibition(ExhibitionID)
);


-- STEP 2: Populate Genre table (3 records minimum) — single INSERT statement
-- Populate Genre table
INSERT INTO Genre (Description)
VALUES
    ('Painting'),      -- becomes GenreID 1
    ('Sculpture'),     -- becomes GenreID 2
    ('Photography');   -- becomes GenreID 3


-- Populate Artist table (5 records minimum) — single INSERT statement
-- Populate Artist table
INSERT INTO Artist (Name, Surname)
VALUES
    ('John', 'Smith'),      -- ArtistID 1
    ('Maria', 'Johnson'),   -- ArtistID 2
    ('Thabo', 'Nkosi'),     -- ArtistID 3
    ('Sarah', 'Naidoo'),    -- ArtistID 4
    ('Peter', 'van Wyk');   -- ArtistID 5


-- Populate Artwork table (20 records minimum) — single INSERT statement
-- Populate Artwork table (GenreID / ArtistID reference the
-- known sequential IDs assigned in 2.1 and 2.2 above)
INSERT INTO Artwork (Title, GenreID, ArtistID)
VALUES
    ('Sunset Dreams', 1, 1),
    ('Ocean Whispers', 1, 2),
    ('City Lights', 3, 3),
    ('Bronze Warrior', 2, 4),
    ('Golden Fields', 1, 5),
    ('Silent Echo', 2, 1),
    ('Morning Mist', 3, 2),
    ('Desert Rose', 1, 3),
    ('Iron Will', 2, 4),
    ('Autumn Leaves', 1, 5),
    ('Portrait of Time', 3, 1),
    ('Marble Dreams', 2, 2),
    ('Winter Solitude', 1, 3),
    ('Urban Jungle', 3, 4),
    ('Stone Guardian', 2, 5),
    ('Blue Horizon', 1, 1),
    ('Fractured Light', 3, 2),
    ('Clay Vessel', 2, 3),
    ('Whispering Woods', 1, 4),
    ('Reflections', 3, 5);   -- ArtworkID 1 through 20, in order

-- Populate Exhibition table (15 records minimum) — single INSERT statement
-- Populate Exhibition table
INSERT INTO Exhibition (Description)
VALUES
    ('Spring Art Showcase'),
    ('Modern Masters Exhibit'),
    ('Contemporary Visions'),
    ('Nature and Form'),
    ('Urban Perspectives'),
    ('Emerging Artists Fair'),
    ('Sculpture in the Park'),
    ('Light and Shadow'),
    ('Cultural Heritage Expo'),
    ('Abstract Realities'),
    ('Portrait Gallery Night'),
    ('Coastal Inspirations'),
    ('Winter Art Fair'),
    ('Timeless Impressions'),
    ('New Horizons Exhibition');   -- ExhibitionID 1 through 15


-- Populate Entry table
INSERT INTO Entry (ArtworkID, ExhibitionID)
VALUES
    (1, 1), (2, 2), (3, 3), (4, 4), (5, 5),
    (6, 6), (7, 7), (8, 8), (9, 9), (10, 10),
    (11, 11), (12, 12), (13, 13), (14, 14), (15, 15),
    (16, 1), (17, 2), (18, 3), (19, 4), (20, 5),
    (1, 2);   -- Artwork 1 entered into a second exhibition


-- STEP 3: Update the title of an existing artwork
UPDATE Artwork
SET Title = 'Sunset Dreams (Revised Edition)'
WHERE ArtworkID = 1;


-- STEP 4: Remove Artwork 10's entry into 'Abstract Realities'
-- (the exhibition organisers have withdrawn this piece)
DELETE FROM Entry
WHERE EntryID = 10;

-- The statement below is NOT run, because it would fail:
-- DELETE FROM Genre WHERE GenreID = 1;
-- Msg 547: The DELETE statement conflicted with the
-- FOREIGN KEY constraint, because Artwork rows still
-- store GenreID = 1 ('Painting'). Genre 1 could only be
-- deleted once every Artwork referencing it is deleted
-- or reassigned to a different genre first.


-- STEP 5: Report: all artwork titles with their artist and genre,
-- sorted alphabetically by genre, then by artwork title
SELECT
    g.Description AS Genre,
    a.Title AS ArtworkTitle,
    CONCAT(ar.Name, ' ', ar.Surname) AS Artist
FROM Artwork a
INNER JOIN Genre g ON a.GenreID = g.GenreID
INNER JOIN Artist ar ON a.ArtistID = ar.ArtistID
ORDER BY g.Description ASC, a.Title ASC;



-- STEP 6: Report: number of artworks per genre
SELECT
    g.Description AS Genre,
    COUNT(a.ArtworkID) AS NumberOfArtworks
FROM Artwork a
INNER JOIN Genre g ON a.GenreID = g.GenreID
GROUP BY g.Description
ORDER BY g.Description ASC;


-- STEP 7: Report: exhibitions that have more than one artwork entered
SELECT
    ex.Description AS Exhibition,
    COUNT(en.EntryID) AS NumberOfArtworksEntered
FROM Entry en
INNER JOIN Exhibition ex ON en.ExhibitionID = ex.ExhibitionID
GROUP BY ex.Description
HAVING COUNT(en.EntryID) > 1
ORDER BY NumberOfArtworksEntered DESC;


-- STEP 8: Report: full exhibition entry catalogue
SELECT
    a.Title AS ArtworkTitle,
    CONCAT(ar.Name, ' ', ar.Surname) AS Artist,
    g.Description AS Genre,
    ex.Description AS Exhibition
FROM Entry en
INNER JOIN Artwork a ON en.ArtworkID = a.ArtworkID
INNER JOIN Artist ar ON a.ArtistID = ar.ArtistID
INNER JOIN Genre g ON a.GenreID = g.GenreID
INNER JOIN Exhibition ex ON en.ExhibitionID = ex.ExhibitionID
ORDER BY a.Title ASC, ex.Description ASC;