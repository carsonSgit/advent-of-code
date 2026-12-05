chain: roygbv

from \ to X
  r	o	y	g	b	v
r	6	1	2	3	4	5
o	5	6	1	2	3	4
y	4	5	6	1	2	3
g	3	4	5	6	1	2
b	2	3	4	5	6	1
v	1	2	3	4	5	6

the same colour as current node -> 6 steps

---

for traversal, best to map chars to numbers
r o y g b v = 0 1 2 3 4 5

```
# find distance
d = (t - cur) mod 6
# if modulo = 0 then the char is the same as current so we take 6 steps
if d == 0: d = 6
cur = t
total += d
```
