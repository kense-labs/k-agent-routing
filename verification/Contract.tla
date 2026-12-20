---- MODULE Contract ----
\* sync: 3c4da5d75a85ad9ed6de84a7d200c24e518c4a50
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@3c4da5d
\* anchor accepted: verification/model.k:5@3c4da5d
\* anchor post: verification/model.k:5@3c4da5d
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {4,7,8}
Observed == {4,7,8}
PostOK == {1,2,3,4,5,6,7,8,9}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@3c4da5d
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
