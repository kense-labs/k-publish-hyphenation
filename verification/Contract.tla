---- MODULE Contract ----
\* sync: d64b4c9f553fcd52ded078822c15b8bd24978059
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@d64b4c9
\* anchor accepted: verification/model.k:5@d64b4c9
\* anchor post: verification/model.k:5@d64b4c9
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {2,4,6,8,10,16}
Observed == {2,4,6,8,10,16}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@d64b4c9
Evaluate == /\ sample = 0
            /\ \E i \in 1..Cases :
                /\ sample' = i
                /\ accepted' = (i \in Observed)
                /\ post' = (i \in PostOK)
\* anchor Done: model-only — terminal observation
Done == /\ sample > 0
        /\ UNCHANGED vars
Next == Evaluate \/ Done
ContractHolds == (sample = 0) \/ ((accepted = (sample \in Expected)) /\ post)
====
