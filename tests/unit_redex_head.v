From Trocq Require Import Stdlib Trocq.
From Stdlib Require Import NArith.

Set Universe Polymorphism.

(* Applications starting with a beta-redex *)

Axiom RN : Param44.Rel N nat.
Axiom RN0 : RN 0%N O.
Axiom P : N -> Type.
Axiom P' : nat -> Type.
Axiom RP : forall n n' (nr : RN n n'), Param44.Rel (P n) (P' n').
Trocq Use RN RN0 RP.

Axiom cheat : forall A, A.

Lemma redex_head_gref : forall (g : N -> N), P ((fun h : N -> N => h 0%N) g).
Proof. trocq. exact (cheat _). Qed.

Lemma redex_head_sort : forall (n : N), (fun (Y : N -> Type) => Y n) P.
Proof. trocq. exact (cheat _). Qed.
