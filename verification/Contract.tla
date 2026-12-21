---- MODULE Contract ----
\* sync: 64367c152667716ac006b81957b581839b423b3e
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@64367c1
\* anchor accepted: verification/model.k:5@64367c1
\* anchor post: verification/model.k:5@64367c1
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {5,6}
Observed == {5,6}
PostOK == {1,2,3,4,5,6}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@64367c1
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
