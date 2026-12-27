SELECT * FROM weather, cities
    WHERE city = name;

SELECT city, temp_lo, temp_hi, prcp, date, location
    FROM weather, cities
    WHERE cities.name = weather.city;

SELECT * FROM weather
    LEFT OUTER JOIN cities ON weather.city = cities.name;

SELECT w.city, w.temp_lo, w.temp_hi, w.prcp, w.date, c.location
    FROM weather w, cities c
    WHERE c.name = w.city;

SELECT W1.city, W1.temp_lo AS low, W1.temp_hi AS high,
       W2.city, W2.temp_lo AS low, W2.temp_hi AS high
    FROM weather W1, weather W2
    WHERE W1.temp_lo < W2.temp_lo
      AND W1.temp_hi > W2.temp_hi;
