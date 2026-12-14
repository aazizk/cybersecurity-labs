# Lists the ID of every security group that has an inbound rule allowing 0.0.0.0/0
# on port 22, 3389, 3306, 5432 or 1433 (a rule with no port range counts as all ports).
.SecurityGroups[] | . as $g | .IpPermissions[]?
  | select(any(.IpRanges[]?; .CidrIp=="0.0.0.0/0"))
  | select((.FromPort // 0) as $f | (.ToPort // 65535) as $t | any([22,3389,3306,5432,1433][]; . >= $f and . <= $t))
  | $g.GroupId
