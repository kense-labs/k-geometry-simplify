---- MODULE Contract ----
\* sync: ddd7c0e80ee3b30e05631676cb0d54ab6f9289bb
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@ddd7c0e
\* anchor accepted: verification/model.k:5@ddd7c0e
\* anchor post: verification/model.k:5@ddd7c0e
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {2,3,4,5,7,8,9,10,12,13,14,15}
Observed == {2,3,4,5,7,8,9,10,12,13,14,15}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@ddd7c0e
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
