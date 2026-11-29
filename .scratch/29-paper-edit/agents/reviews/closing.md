Plan 29. paper edit: priced usage of its agents
Prices from /Users/axelfaes/.local/share/ordo-stable/skills/orchestration/plan-orchestration/templates/prices.txt:
Prices in US dollars per million tokens, copied by hand from https://platform.claude.com/docs/en/about-claude/pricing.
Response bodies: none, so every cost is a lower bound.

Role                   Agents  No body  Input  Cache write 5m  Cache write 1h  Cache read  Output  Cost (USD)
builder                     1      175    356         1381014               0    36322720  196416     >=18.10
brief check                 1       52    110          226266               0     7834805   51420      >=3.73
reviewer                    1       40     84          209018               0     6119367   32805      >=2.93
reviewer over a round       4      106    216          585517               0    11436904   91977      >=3.53
Total                       7      373    766         2401815               0    61713796  372618     >=28.28

Agent              Role                             Model              No body  Input  Cache write 5m  Cache write 1h  Cache read  Output  Cost (USD)
a08152f8d9daf8063  builder of step 1                claude-opus-5-5        175    356         1381014               0    36322720  196416     >=18.10
a25ff50f02078653c  brief check of step 1            claude-opus-5-5         52    110          226266               0     7834805   51420      >=3.73
a4450f537e591f342  reviewer of step 1               claude-opus-5-5         40     84          209018               0     6119367   32805      >=2.93
a9b83a753a38ea88f  reviewer of step 1 over round 1  claude-sonnet-5-5       36     72          158292               0     4219490   27722      >=1.10
a6aaa0e49eefaa0d1  reviewer of step 1 over round 2  claude-sonnet-5-5       26     52          178075               0     2899514   37267      >=1.11
a2f5c1e270ffe0150  reviewer of step 1 over round 3  claude-sonnet-5-5       28     58          149158               0     3131828   21962      >=0.91
a59c9b3db2f6f07ae  reviewer of step 1 over round 3  claude-sonnet-5-5       16     34           99992               0     1186072    5026      >=0.42
