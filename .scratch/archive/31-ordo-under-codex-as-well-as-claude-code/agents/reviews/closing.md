Plan 31. Ordo under Codex as well as Claude Code: priced usage of its agents
Prices from /Users/axelfaes/.local/share/ordo-stable/skills/orchestration/plan-orchestration/templates/prices.txt:
Prices in US dollars per million tokens, copied by hand from https://platform.claude.com/docs/en/about-claude/pricing for the Claude models and from https://developers.openai.com/api/docs/pricing (Standard, text tokens) for the GPT models.
Response bodies: none, so every cost is a lower bound.

Role                   Agents  No body  Input  Cache write 5m  Cache write 1h  Cache read  Output  Cost (USD)
builder                     3      325    664         1394676               0    64138842  365415     >=27.11
brief check                 2       73    150          307945               0     8376283   79170      >=4.80
reviewer                    3      103    208          526750               0    17388718   82365      >=7.76
reviewer over a round       3       61    124          347303               0     5873753   38467      >=1.84
grill lookup                2       44     90          232857               0     3675628   38217      >=2.66
Total                      13      606   1236         2809531               0    99453224  603634     >=44.18

Agent              Role                             Model              No body  Input  Cache write 5m  Cache write 1h  Cache read  Output  Cost (USD)
ade5a8462d16ee7c6  builder of step 1                claude-opus-5-5        241    490          847392               0    51286396  262986     >=19.76
aa407896028a5bc82  builder of step 2                claude-opus-5-5         70    144          441487               0    11632845   90124      >=6.34
a72212cc25d014778  builder of step 3                claude-opus-5-5         14     30          105797               0     1219601   12305      >=1.02
a18b7dabc193f00f5  brief check of step 1            claude-opus-5-5         44     90          168788               0     5440751   50054      >=2.93
a0b665a5b6f715e80  brief check of step 2            claude-opus-5-5         29     60          139157               0     2935532   29116      >=1.87
ac34158dbfd57f9c9  reviewer of step 1               claude-opus-5-5         65    132          305099               0    13840116   40001      >=5.09
aedc1edead1bff769  reviewer of step 2               claude-opus-5-5         24     48          140682               0     2599967   28071      >=1.79
ab75fc5fdfacd9e51  reviewer of step 3               claude-opus-5-5         14     28           80969               0      948635   14293      >=0.88
a352a0c1d52856bb3  reviewer of step 1 over round 1  claude-sonnet-5-5       37     76          168935               0     4317298   26139      >=1.12
a54a7e44155d708f5  reviewer of step 2 over round 1  claude-sonnet-5-5       11     22           92198               0      718916    4891      >=0.35
a9a48bcb792306bdc  reviewer of step 2 over round 1  claude-sonnet-5-5       13     26           86170               0      837539    7437      >=0.37
a5ab4b068cd8dccf8  grill lookup                     claude-opus-5-5         25     50          150397               0     2477845   25000      >=1.75
a67ecc1d6f7fe814e  grill lookup                     claude-opus-5-5         19     40           82460               0     1197783   13217      >=0.92
