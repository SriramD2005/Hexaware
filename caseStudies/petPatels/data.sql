-- PetPals: sample data (run after 01, on empty tables)
USE PetPals;
GO
SET XACT_ABORT ON;

IF NOT EXISTS (SELECT 1 FROM Shelters)
BEGIN
    BEGIN TRANSACTION;

    INSERT INTO Shelters (Name, Location) VALUES
    ('Happy Paws', 'Chennai'),
    ('Safe Haven', 'Bangalore'),
    ('Furry Friends', 'Chennai'),
    ('New Hope', 'Mumbai');

    INSERT INTO Users (UserName) VALUES
    ('Arun'), ('Priya'), ('Karthik'), ('Meena');

    INSERT INTO Pets (Name, Age, Breed, Type, AvailableForAdoption, ShelterID, OwnerID) VALUES
    ('Bruno', 2, 'Labrador', 'Dog', 1, 1, NULL),
    ('Max',   4, 'Labrador', 'Dog', 1, 1, NULL),
    ('Misty', 1, 'Persian',  'Cat', 1, 2, NULL),
    ('Rocky', 6, 'Beagle',   'Dog', 0, 1, 1),
    ('Luna',  3, 'Siamese',  'Cat', 0, 3, 2),
    ('Coco',  7, 'Pug',      'Dog', 1, 3, NULL),
    ('Simba', 5, 'Persian',  'Cat', 0, 1, 3);

    INSERT INTO Donations (DonorName, DonationType, DonationAmount, DonationItem, DonationDate, ShelterID) VALUES
    ('Ravi',  'Cash', 5000, NULL,       '2026-01-15', 1),
    ('Sneha', 'Item', NULL, 'Dog food', '2026-01-20', 2),
    ('John',  'Cash', 2500, NULL,       '2026-03-05', 2),
    ('Divya', 'Cash', 1500, NULL,       '2026-03-18', 1),
    ('Imran', 'Cash', 3000, NULL,       '2026-05-10', 3);

    INSERT INTO AdoptionEvents (EventName, EventDate, Location, ShelterID) VALUES
    ('Adopt a Friend', '2026-02-14 10:00', 'Chennai', 1),
    ('Paws Fest',      '2026-04-20 11:00', 'Bangalore', 2),
    ('Home for All',   '2026-06-07 09:30', 'Chennai', 3);

    INSERT INTO Participants (ParticipantName, ParticipantType, EventID) VALUES
    ('Happy Paws', 'Shelter', 1),
    ('Arun',       'Adopter', 1),
    ('Priya',      'Adopter', 1),
    ('Safe Haven', 'Shelter', 2),
    ('Karthik',    'Adopter', 2),
    ('Meena',      'Adopter', 3);

    INSERT INTO Adoption (PetID, UserID, AdoptionDate) VALUES
    (4, 1, '2026-02-14'),
    (5, 2, '2026-02-14'),
    (7, 3, '2026-04-20');

    COMMIT;
END
GO