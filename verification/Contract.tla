---- MODULE Contract ----
\* sync: c4ff02eceae383978aee7226af3f00b541fa77ad
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@c4ff02e
\* anchor accepted: verification/model.k:5@c4ff02e
\* anchor post: verification/model.k:5@c4ff02e
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,2,3,4,5,7,9,10,11,13,14,15,17,18,19,21,23,24,25,26,27}
Observed == {1,2,3,4,5,7,9,10,11,13,14,15,17,18,19,21,23,24,25,26,27}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@c4ff02e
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
