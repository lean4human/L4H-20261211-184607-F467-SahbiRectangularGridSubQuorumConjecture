import Mathlib

def wishpool_target_prop : Prop := by
  classical
  exact
    ∀ m n : Nat, 1 ≤ m → 1 ≤ n →
      let Vertex := Fin m × Fin n
      let adjacent (u v : Vertex) : Prop :=
        (u.1 = v.1 ∧ (u.2.val + 1 = v.2.val ∨ v.2.val + 1 = u.2.val)) ∨
        (u.2 = v.2 ∧ (u.1.val + 1 = v.1.val ∨ v.1.val + 1 = u.1.val))
      let closedAdjacent (u v : Vertex) : Prop := u = v ∨ adjacent u v
      let colorCounts : Set Nat :=
        {k | 0 < k ∧
          ∃ (S : Finset Vertex) (color : S → Fin k),
            Function.Surjective color ∧
              ∀ v : S,
                2 * (S.attach.filter (fun w : S =>
                  closedAdjacent v.val w.val ∧ color w = color v)).card ≥
                  (S.attach.filter (fun w : S => closedAdjacent v.val w.val)).card}
      let independentSizes : Set Nat :=
        {k | ∃ S : Finset Vertex,
          S.card = k ∧ ∀ v ∈ S, (S.filter (adjacent v)).card ≤ 1}
      let orientedBound (height width : Nat) : Nat :=
        ((height + 1) / 2) * ((2 * width + 2) / 3) + (height / 2) * (width / 3)
      let bound := max (orientedBound m n) (orientedBound n m)
      IsGreatest colorCounts bound ∧ IsGreatest independentSizes bound
