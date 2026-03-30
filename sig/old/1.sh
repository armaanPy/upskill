# Problem 1
grep "Stale quote" trading.log | awk '{print $7}' | sed 's/,//'

# Problem 2
grep "ERROR" trading.log | awk '{print $3}' | sed 's/://' | uniq -c

# Problem 3
grep "orderId" trading.log | sed 's/orderId=.*/orderId=XXXXX/'

# Problem 4
grep "OrderGateway" trading.log | awk '{print $4}' | uniq -c