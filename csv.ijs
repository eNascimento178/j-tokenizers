m=: 256$0        NB. X other
m=: 1  (44)} m   NB. , comma
m=: 2  (34)} m   NB. " quote
m=: 3  (13)} m   NB. CR
m=: 4  (10)} m   NB. LF


NB.          X    ,    "    CR   LF
s=: 1 5 2 $ 1 1  5 1  2 1  4 1  5 1   NB. 0 start
s=: s,5 2 $ 1 0  5 2  1 0  4 2  5 2   NB. 1 unquoted field
s=: s,5 2 $ 2 0  2 0  3 0  2 0  2 0   NB. 2 quoted field
s=: s,5 2 $ 1 0  5 2  2 0  4 2  5 2   NB. 3 "" = escaped quote
s=: s,5 2 $ 1 2  5 2  2 2  4 2  5 0   NB. 4 CR found: LF completes CR LF
s=: s,5 2 $ 1 2  5 2  2 2  4 2  5 2   NB. 5 separator done: next char starts a new token


sample=:{{)n
MONTH,ITEM,GENRE,DEVELOPER/PUBLISHER,PRICE,RATING,PLATFORM,TYPE,GAME,INCLUDED,AVAILABLE
Aug-2026,Conquest Dark,No Info,No Info,-1,No Info,steam,game,none,none,true
Aug-2026,Dark Envoy,No Info,No Info,-1,No Info,steam,game,none,none,true
Aug-2026,Dead Cells + The Bad Seed DLC,No Info,No Info,-1,No Info,steam,bundle,Dead Cells,The Bad Seed,false
}}


(0;s;m) ;: sample
