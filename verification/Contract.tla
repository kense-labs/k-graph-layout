---- MODULE Contract ----
\* sync: 1c9926cd38983bf873ff45bf1b1b870cabe7c99f
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@1c9926c
\* anchor accepted: verification/model.k:5@1c9926c
\* anchor post: verification/model.k:5@1c9926c
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {7,8,9,10,11,12,13,14,15,16,17,18}
Observed == {7,8,9,10,11,12,13,14,15,16,17,18}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@1c9926c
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
