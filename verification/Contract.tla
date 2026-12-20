---- MODULE Contract ----
\* sync: b28e21e1b5dcaa5896554c310b1ade78710951c5
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@b28e21e
\* anchor accepted: verification/model.k:5@b28e21e
\* anchor post: verification/model.k:5@b28e21e
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {2,3,4,5,7,8,9,10,12,13,14,15}
Observed == {2,3,4,5,7,8,9,10,12,13,14,15}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@b28e21e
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
