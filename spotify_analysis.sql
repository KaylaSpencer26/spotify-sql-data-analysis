--Who are the top 10 artists based on popularity?  
SELECT 
artist_name, 
AVG(popularity) AS Most_Popular_Songs_Avg  
FROM Spotifydata 
GROUP BY artist_name
ORDER BY Most_Popular_Songs_Avg DESC 
LIMIT 10; 

--What artist released the longest song?  
SELECT 
artist_name, 
track_name, 
duration_ms 
FROM Spotifydata 
ORDER BY duration_ms DESC 
LIMIT 1;  

--What's the average danceability for the 10 most popular songs?  
SELECT AVG(danceability)
FROM (SELECT danceability 
FROM Spotifydata  
ORDER BY popularity DESC 
LIMIT 10) AS TopSongs;    

-- what songs has the most speechiness 
SELECT 
artist_name, track_name, 
speechiness 
FROM Spotifydata
ORDER BY speechiness DESC 
LIMIT 10;  

-- How does the average energy compare acorss artist?  
SELECT artist_name,
avg(energy)AS avg_energy 
FROM Spotifydata 
GROUP BY artist_name 
ORDER BY avg_energy DESC; 
 
--Which artists have the most tracks represented?  
SELECT artist_name, 
COUNT(track_name) AS Number_of_tracks 
FROM Spotifydata 
GROUP By artist_name 
ORDER BY Number_of_tracks DESC; 


-- How does average popularity compare between high-energy and low-energy songs?
SELECT
CASE
WHEN energy <.5 THEN 'low_energy'
WHEN energy >=.5 THEN 'high_energy'
ELSE 'unknown'
END AS Energy_levels,
AVG(popularity) AS Avg_Popularity
FROM Spotifydata
GROUP BY Energy_levels
ORDER BY Avg_Popularity DESC;
