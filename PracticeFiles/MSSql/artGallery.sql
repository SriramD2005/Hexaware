use VirtualArtGallery;

-- q12
SELECT Name FROM Artists as a
WHERE 
(select COUNT(*) from Categories) = 
(
    select COUNT(distinct CategoryId) FROM Artworks as aw
    WHERE a.ArtistID = aw.ArtistID
    group by ArtistID
);