USE ride_sharing_db;

SELECT *
FROM Drivers
ORDER BY RATING DESC
LIMIT 5;

-- 1
SELECT
    DriverID,
    Name,
    Rating,
    TotalRides
FROM Drivers
ORDER BY Rating DESC
LIMIT 5;


-- 2 
SELECT DriverID, Name,TotalRides
FROM Drivers
ORDER BY Rides ASC
LIMIT 5;

-- 3 
SELECT SUM(Fare) AS TotalRevenue
FROM Rides;

-- 4
SELECT Riders.City AS Area,
COUNT(Rides.RideID) AS TotalRides
FROM Riders 
JOIN Rides ON Riders.RiderID = Rides.RiderID
GROUP BY Riders.City
ORDER BY TotalRides DESC
LIMIT 1;


-- 5

SELECT DriverID, Name, TotalRevenue,
SUM(Drivers.TotalRides) AS TotalRevenue 
From Drivers;


-- 6
SELECT
    d.DriverID,
    d.Name,
    SUM(r.Fare) AS `Total Revenue`
FROM Drivers d
INNER JOIN Rides r
    ON d.DriverID = r.DriverID
INNER JOIN Riders ri
    ON r.RiderID = ri.RiderID
WHERE ri.City IN (
    'Lekki',
    'Ikeja',
    'Surulere',
    'Yaba',
    'Victoria Island'
)
GROUP BY d.DriverID, d.Name
ORDER BY `Total Revenue` DESC
LIMIT 1;


-- 7

SELECT
    rd.RiderID,
    rd.Name,
    ROUND(AVG(r.Rating), 2) AS `Average Rating`
FROM Riders rd
JOIN Rides r ON rd.RiderID = r.RiderID
GROUP BY rd.RiderID, rd.Name
HAVING AVG(r.Rating) < 3;


-- 8 

SELECT
    area AS Area,
    ROUND(AVG(fare), 2) AS `Average Fare`
FROM trips
WHERE city = 'Lagos'
GROUP BY area
ORDER BY AVG(fare) DESC
LIMIT 5;


-- 9

SELECT d.DriverID, d.Name
FROM Drivers d
WHERE NOT EXISTS (
    SELECT 1
    FROM Rides r
    WHERE r.DriverID = d.DriverID
      AND r.RideDate >= CURDATE() - INTERVAL 30 DAY
);


-- 10 

SELECT RideID, DistanceKM, DriverID, RiderID
FROM Rides
ORDER BY DistanceKM DESC, RideID ASC
LIMIT 5;


-- 11

SELECT
    DriverID,
    COUNT(*) AS `Total Rides`
FROM Rides
GROUP BY DriverID
ORDER BY COUNT(*) DESC, DriverID ASC;


-- 12 

SELECT
    p.PaymentMethod AS `Payment Method`,
    COUNT(*) AS `Number of Transaction`
FROM Payments p
JOIN Rides r ON p.RideID = r.RideID
WHERE r.Fare > 50000
GROUP BY p.PaymentMethod
ORDER BY COUNT(*) DESC;


-- 13

SELECT RideID, Duration, DriverID, RiderID
FROM Rides
WHERE Duration > 120
ORDER BY Duration DESC;