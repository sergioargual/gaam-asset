SELECT
	shareholder_id,
	SUM(share_exchange_quantity) as total_own_share
FROM(
		
	SELECT h.shareholder_id,  h.shareholder_first_name, e.share_exchange_quantity
	FROM shareholder h
	INNER JOIN share_exchange e
	ON e.shareholder_id = h.shareholder_id
	where e.share_exchange_quantity is not null
)
GROUP BY shareholder_id

"SELECT " +
	"shareholder_id, " +
	"SUM(share_exchange_quantity) as total_own_share " +
"FROM( " +
	"SELECT h.shareholder_id,  h.shareholder_first_name, e.share_exchange_quantity " +
	"FROM shareholder h " + 
	"INNER JOIN share_exchange e " +
	"ON e.shareholder_id = h.shareholder_id " +
	"where e.share_exchange_quantity is not null) " + 
"GROUP BY shareholder_id"
	
	