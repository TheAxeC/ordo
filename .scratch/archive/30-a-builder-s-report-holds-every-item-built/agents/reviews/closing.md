Plan 30. A builder's report holds every item built: priced usage of its agents
Prices from /Users/axelfaes/workspace/ordo/skills/orchestration/plan-orchestration/templates/prices.txt:
Prices in US dollars per million tokens, copied by hand from https://platform.claude.com/docs/en/about-claude/pricing.
Response bodies: none, so every cost is a lower bound.

Role                   Agents  No body  Input  Cache write 5m  Cache write 1h  Cache read  Output  Cost (USD)
builder                     1       72    148          442510               0    12178690   58029      >=5.81
brief check                 1       30     60          132573               0     2622682   28867      >=1.76
reviewer                    1       47     94          175763               0     6111767   32128      >=2.74
reviewer over a round       1       21     44          104690               0     1698119   14513      >=0.58
Total                       4      170    346          855536               0    22611258  133537     >=10.90

Agent              Role                             Model              No body  Input  Cache write 5m  Cache write 1h  Cache read  Output  Cost (USD)
ad7cbca4e8d105df5  builder of step 1                claude-opus-5-5         72    148          442510               0    12178690   58029      >=5.81
a68828f1f8f10dfbb  brief check of step 1            claude-opus-5-5         30     60          132573               0     2622682   28867      >=1.76
a71ab241d52f5d0a5  reviewer of step 1               claude-opus-5-5         47     94          175763               0     6111767   32128      >=2.74
a952d76bbd9f17f1f  reviewer of step 1 over round 1  claude-sonnet-5-5       21     44          104690               0     1698119   14513      >=0.58
