-- Find the ten best-selling games

SELECT
	*
FROM game_sales
ORDER BY games_sold DESC
LIMIT 10;



-- Find the ten years with the highest average critic score

SELECT
	u.year,
	u.num_games,
	c.avg_critic_score
FROM users_avg_year_rating u
INNER JOIN critics_avg_year_rating c
ON u.year = c.year
ORDER BY avg_critic_score DESC
LIMIT 10;



-- Find the years where critics and users broadly agreed that the games released were highly rated (score above 9)

SELECT
	u.year,
	u.num_games,
	c.avg_critic_score,
	u.avg_user_score,
	u.avg_user_score - c.avg_critic_score AS diff
FROM users_avg_year_rating u
INNER JOIN critics_avg_year_rating c
ON u.year = c.year
WHERE u.avg_user_score > 9 OR c.avg_critic_score > 9
ORDER BY u.year;