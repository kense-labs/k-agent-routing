---- MODULE Contract ----
\* sync: 70e6243af3a839e73c23b543df8fc8b64d917ccf
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@70e6243
\* anchor accepted: verification/model.k:5@70e6243
\* anchor post: verification/model.k:5@70e6243
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {4,7,8}
Observed == {4,7,8}
PostOK == {1,2,3,4,5,6,7,8,9}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@70e6243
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
