---- MODULE Contract ----
\* sync: d21492e6dce0e85f67c1d315682dd7cbe4e0068a
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@d21492e
\* anchor accepted: verification/model.k:5@d21492e
\* anchor post: verification/model.k:5@d21492e
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {5,6}
Observed == {5,6}
PostOK == {1,2,3,4,5,6}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@d21492e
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
