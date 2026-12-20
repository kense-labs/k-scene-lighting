---- MODULE Contract ----
\* sync: 36279e86c6606b18dcae0ffc9739c1874d8d1244
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@36279e8
\* anchor accepted: verification/model.k:5@36279e8
\* anchor post: verification/model.k:5@36279e8
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {5,6}
Observed == {5,6}
PostOK == {1,2,3,4,5,6}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@36279e8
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
