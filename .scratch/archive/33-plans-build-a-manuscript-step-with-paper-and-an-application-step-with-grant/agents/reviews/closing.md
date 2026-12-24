Plan 33. Plans build a manuscript step with paper and an application step with grant: priced usage of its agents
Prices from /Users/axelfaes/.local/share/ordo-stable/skills/orchestration/plan-orchestration/templates/prices.txt:
Prices in US dollars per million tokens, copied by hand from https://platform.claude.com/docs/en/about-claude/pricing for the Claude models and from https://developers.openai.com/api/docs/pricing (Standard, text tokens) for the GPT models.
Response bodies: none, so every cost is a lower bound.

Role                   Agents  No body  Input  Cache write 5m  Cache write 1h  Cache read  Output  Cost (USD)
builder                     3       61    122         1282925               0     9679688  152862     >=11.41
brief check                 3       27     58          824309               0     3793046   74634      >=6.37
reviewer                    4       43     92         1088086               0     6103771   87425      >=8.41
reviewer over a round       3       55    118          648093               0     8295098   93189      >=3.38
other                      26      275    604         3890981               0    41153894  414731     >=35.46
Total                      39      461    994         7734394               0    69025497  822841     >=65.04

Agent              Role                                                                                            Model              No body  Input  Cache write 5m  Cache write 1h  Cache read  Output  Cost (USD)
ab62c257d36a70b9a  builder of step 1                                                                               claude-opus-5-6         38     76         1000410               0     7299415  116579      >=8.79
ab457ca4e5100afa8  builder of step 1a                                                                              claude-opus-5-6         15     30          165607               0     1787129   23844      >=1.66
a5a8501ab4ce929c2  builder of step 2a                                                                              claude-opus-5-6          8     16          116908               0      593144   12439      >=0.95
aecd4b41fb728335e  brief check of step 1                                                                           claude-opus-5-6          8     18          291871               0     1120017   29421      >=2.27
a10a5858b86759ed3  brief check of step 1a                                                                          claude-opus-5-6         10     20          213426               0     1196084   19518      >=1.70
aa6429eb1f32bd52c  brief check of step 2                                                                           claude-opus-5-6          9     20          319012               0     1476945   25695      >=2.40
a6abb1565c68b3b1e  reviewer of step 1                                                                              claude-opus-5-6         14     30          455894               0     2129837   33420      >=3.37
ac490d128d1820435  reviewer of step 1a                                                                             claude-opus-5-6          6     12          158946               0      557297   13896      >=1.18
a4936ed01edc629e0  reviewer of step 2                                                                              claude-opus-5-6         15     34          334432               0     2706188   26293      >=2.74
a1ef6487a5224697f  reviewer of step 2a                                                                             claude-opus-5-6          8     16          138814               0      710449   13816      >=1.11
a9a4ee73204cbe76a  reviewer of step 1 over round 1                                                                 claude-sonnet-5-6       28     60          304927               0     5070823   48696      >=1.76
a6f299255eb5cc7c9  reviewer of step 1a over round 1                                                                claude-sonnet-5-6       10     22          152440               0      968923   17588      >=0.65
af2cbbcea3325b43e  reviewer of step 2 over round 1                                                                 claude-sonnet-5-6       17     36          190726               0     2255352   26905      >=0.97
a64b1094a511c62f8  agent of step 2, opened the two plans with /plan                                                claude-opus-5-6         14     36          117758               0     1205220   17621      >=1.18
a82a015bee71afb8b  agent of step 2, ran /plan-orchestration                                                        claude-opus-5-6        132    300         1608806               0    31361054  185180     >=18.02
a3caf017d86ee4927  gate's run of step 2, application, brief check of step 1                                        claude-opus-5-6          7     14          113582               0      506477   11135      >=0.89
ae9daeebb666db460  gate's run of step 2, application, grant draft writer of step 1                                 claude-opus-5-6          7     16          174149               0      439939   12738      >=1.21
a28f8670c96f99930  gate's run of step 2, application, grant writing-review checking agent of step 1                claude-opus-5-6          2      4           38001               0       57790    3669      >=0.27
a5ebb562c2a93db68  gate's run of step 2, application, grant writing-review section agent of step 1                 claude-opus-5-6          2      4           36557               0       56346    2398      >=0.24
a1530de7e0a47eeb8  gate's run of step 2, application, grant writing-review sentence agent of step 1                claude-opus-5-6          2      4           39161               0       58950    1371      >=0.24
ac474605b39410344  gate's run of step 2, application, grant writing-review whole-draft agent of step 1             claude-opus-5-6          2      4           35576               0       55365    1167      >=0.21
a6e519d2334186d52  gate's run of step 2, application, reviewer of step 1                                           claude-opus-5-6          5     10           87513               0      303288    7477      >=0.65
a3a1c16b5f2b18e35  gate's run of step 2, manuscript, brief check of step 1                                         claude-opus-5-6          8     16          102555               0      538458   10950      >=0.84
a1917708d040995fa  gate's run of step 2, manuscript, paper citation compliance (the further run) of step 1         claude-opus-5-6          8     16          121630               0      725895   16327      >=1.08
a39f26d5f98f3c8a0  gate's run of step 2, manuscript, paper citation compliance agent of step 1                     claude-opus-5-6          8     16          117070               0      677247   16001      >=1.04
a57747ff1f6796e1a  gate's run of step 2, manuscript, paper citation compliance agent of the round 1 run of step 1  claude-opus-5-6          9     18          138459               0      847978   15871      >=1.18
a19f50e39c2393dcc  gate's run of step 2, manuscript, paper draft writer (the further run) of step 1                claude-opus-5-6          5     10           88458               0      318888    6068      >=0.63
a4a31310ce4710fdf  gate's run of step 2, manuscript, paper draft writer of step 1                                  claude-opus-5-6          8     18          191146               0      561754   15897      >=1.39
a39226885729ca627  gate's run of step 2, manuscript, paper draft writer of the round 1 run of step 1               claude-opus-5-6          5     10           89192               0      323582    9560      >=0.70
a75585f023bdbbd0a  gate's run of step 2, manuscript, paper draft writer of the small fix run of step 1             claude-opus-5-6          4      8           72547               0      205514    3646      >=0.48
a7fb250ce75fb224a  gate's run of step 2, manuscript, paper peer reviewer (the further run) of step 1               claude-opus-5-6          8     18           75352               0      489244   11195      >=0.70
a17f998e47d1a6f3b  gate's run of step 2, manuscript, paper peer reviewer of step 1                                 claude-opus-5-6          9     20          142880               0      509140   15970      >=1.14
a9d35abed3ca308b3  gate's run of step 2, manuscript, paper peer reviewer of the round 1 run of step 1              claude-opus-5-6          7     16           81820               0      420707   15557      >=0.80
a90a5cca778cb0ce7  gate's run of step 2, manuscript, paper writing review, checking agent of step 1                claude-opus-5-6          2      4           39846               0       58399    4431      >=0.30
a54ca5d7eca0f1e0f  gate's run of step 2, manuscript, paper writing review, section agent of step 1                 claude-opus-5-6          2      4           37797               0       56350    2626      >=0.25
a0bbc53a094364db2  gate's run of step 2, manuscript, paper writing review, sentence agent of step 1                claude-opus-5-6          2      4           40401               0       58954    1660      >=0.25
ab2c25fe7c19087cb  gate's run of step 2, manuscript, paper writing review, whole-draft agent of step 1             claude-opus-5-6          2      4           36816               0       55369    1772      >=0.23
a942eb3e2e81bb45c  gate's run of step 2, manuscript, reviewer of step 1                                            claude-opus-5-6          8     16          127170               0      730818   12020      >=1.02
a32b95b227638dd30  gate's run of step 2, manuscript, reviewer of step 1 over round 1                               claude-sonnet-5-6        7     14          136739               0      531168   12424      >=0.52
