-- Virtual Art Gallery: queries 1 to 20
USE VirtualArtGallery;
GO

-- 1. Artists and artwork count, highest first
SELECT a.Name, COUNT(w.ArtworkID) AS ArtworkCount
FROM Artists a LEFT JOIN Artworks w ON w.ArtistID = a.ArtistID
GROUP BY a.ArtistID, a.Name
ORDER BY ArtworkCount DESC;

-- 2. Artworks by Spanish and Dutch artists, oldest first
SELECT w.Title, w.[Year]
FROM Artworks w JOIN Artists a ON a.ArtistID = w.ArtistID
WHERE a.Nationality IN ('Spanish', 'Dutch')
ORDER BY w.[Year];

-- 3. Artists with paintings and their count
SELECT a.Name, COUNT(*) AS PaintingCount
FROM Artists a
JOIN Artworks w ON w.ArtistID = a.ArtistID
JOIN Categories c ON c.CategoryID = w.CategoryID
WHERE c.Name = 'Painting'
GROUP BY a.ArtistID, a.Name;

-- 4. Artworks in Modern Art Masterpieces with artist and category
SELECT w.Title, a.Name AS Artist, c.Name AS Category
FROM Exhibitions e
JOIN ExhibitionArtworks ea ON ea.ExhibitionID = e.ExhibitionID
JOIN Artworks w ON w.ArtworkID = ea.ArtworkID
JOIN Artists a ON a.ArtistID = w.ArtistID
JOIN Categories c ON c.CategoryID = w.CategoryID
WHERE e.Title = 'Modern Art Masterpieces';

-- 5. Artists with more than two artworks
SELECT a.Name, COUNT(*) AS ArtworkCount
FROM Artists a JOIN Artworks w ON w.ArtistID = a.ArtistID
GROUP BY a.ArtistID, a.Name
HAVING COUNT(*) > 2;

-- 6. Artworks shown in both exhibitions
SELECT w.Title
FROM Artworks w
JOIN ExhibitionArtworks ea ON ea.ArtworkID = w.ArtworkID
JOIN Exhibitions e ON e.ExhibitionID = ea.ExhibitionID
WHERE e.Title IN ('Modern Art Masterpieces', 'Renaissance Art')
GROUP BY w.ArtworkID, w.Title
HAVING COUNT(DISTINCT e.Title) = 2;

-- 7. Total artworks in each category
SELECT c.Name, COUNT(w.ArtworkID) AS Total
FROM Categories c LEFT JOIN Artworks w ON w.CategoryID = c.CategoryID
GROUP BY c.CategoryID, c.Name;

-- 8. Artists with more than 3 artworks
SELECT a.Name
FROM Artists a JOIN Artworks w ON w.ArtistID = a.ArtistID
GROUP BY a.ArtistID, a.Name
HAVING COUNT(*) > 3;

-- 9. Artworks by artists of one nationality
SELECT w.Title, a.Name
FROM Artworks w JOIN Artists a ON a.ArtistID = w.ArtistID
WHERE a.Nationality = 'Spanish';

-- 10. Exhibitions featuring both Van Gogh and Da Vinci
SELECT e.Title
FROM Exhibitions e
JOIN ExhibitionArtworks ea ON ea.ExhibitionID = e.ExhibitionID
JOIN Artworks w ON w.ArtworkID = ea.ArtworkID
JOIN Artists a ON a.ArtistID = w.ArtistID
WHERE a.Name IN ('Vincent van Gogh', 'Leonardo da Vinci')
GROUP BY e.ExhibitionID, e.Title
HAVING COUNT(DISTINCT a.ArtistID) = 2;

-- 11. Artworks not in any exhibition
SELECT w.Title FROM Artworks w
WHERE NOT EXISTS (SELECT 1 FROM ExhibitionArtworks ea WHERE ea.ArtworkID = w.ArtworkID);

-- 12. Artists with artworks in every category
SELECT a.Name
FROM Artists a JOIN Artworks w ON w.ArtistID = a.ArtistID
GROUP BY a.ArtistID, a.Name
HAVING COUNT(DISTINCT w.CategoryID) = (SELECT COUNT(*) FROM Categories);

-- 13. Total artworks per category (same requirement as 7)
SELECT c.Name, COUNT(w.ArtworkID) AS Total
FROM Categories c LEFT JOIN Artworks w ON w.CategoryID = c.CategoryID
GROUP BY c.CategoryID, c.Name;

-- 14. Artists with more than 2 artworks (same requirement as 5)
SELECT a.Name
FROM Artists a JOIN Artworks w ON w.ArtistID = a.ArtistID
GROUP BY a.ArtistID, a.Name
HAVING COUNT(*) > 2;

-- 15. Average year for categories with more than 1 artwork
SELECT c.Name, AVG(w.[Year]) AS AverageYear
FROM Categories c JOIN Artworks w ON w.CategoryID = c.CategoryID
GROUP BY c.CategoryID, c.Name
HAVING COUNT(*) > 1;

-- 16. Artworks in Modern Art Masterpieces
SELECT w.*
FROM Artworks w
JOIN ExhibitionArtworks ea ON ea.ArtworkID = w.ArtworkID
JOIN Exhibitions e ON e.ExhibitionID = ea.ExhibitionID
WHERE e.Title = 'Modern Art Masterpieces';

-- 17. Categories whose average year is above the overall average
SELECT c.Name, AVG(w.[Year]) AS AverageYear
FROM Categories c JOIN Artworks w ON w.CategoryID = c.CategoryID
GROUP BY c.CategoryID, c.Name
HAVING AVG(w.[Year]) > (SELECT AVG([Year]) FROM Artworks);

-- 18. Artworks never exhibited
SELECT w.Title
FROM Artworks w LEFT JOIN ExhibitionArtworks ea ON ea.ArtworkID = w.ArtworkID
WHERE ea.ArtworkID IS NULL;

-- 19. Artists with work in the same category as Mona Lisa
SELECT DISTINCT a.Name
FROM Artists a JOIN Artworks w ON w.ArtistID = a.ArtistID
WHERE w.CategoryID IN (SELECT CategoryID FROM Artworks WHERE Title = 'Mona Lisa');

-- 20. Artists and their artwork count
SELECT a.Name, COUNT(w.ArtworkID) AS ArtworkCount
FROM Artists a LEFT JOIN Artworks w ON w.ArtistID = a.ArtistID
GROUP BY a.ArtistID, a.Name;