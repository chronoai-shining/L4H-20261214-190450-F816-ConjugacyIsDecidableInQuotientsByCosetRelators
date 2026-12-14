import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (rank m : ℕ), 1 < m →
    let G := FreeGroup (Fin rank)
    ∀ (H K : Subgroup G) (ρ : H ≃* K),
      H.index = m → K.index = m →
      ∀ (κ : G ≃ G), κ 1 = 1 →
        (∀ (h : H) (g : G), κ ((h : G) * g) = (ρ h : G) * κ g) →
        ∀ (t : Fin m → G),
          (∀ g : G, ∃! i : Fin m, g * (t i)⁻¹ ∈ H) →
          ∀ (R : Set (FreeGroup (Fin m))),
            let Words := FreeGroup (Option (Fin rank))
            let includeBase : G →* Words :=
              FreeGroup.lift (fun i => FreeGroup.of (some i))
            let stable : Words := FreeGroup.of none
            let includeCosets : FreeGroup (Fin m) →* Words :=
              FreeGroup.lift (fun i =>
                (includeBase (κ (t i)))⁻¹ * stable * includeBase (t i))
            let hnnRelators : Set Words :=
              {w | ∃ h : H,
                w = stable * includeBase (h : G) * stable⁻¹ * (includeBase (ρ h : G))⁻¹}
            let N := Subgroup.normalClosure (hnnRelators ∪ (includeCosets '' R))
            let letter : ℕ → Words := fun code =>
              let i := code / 2
              let generator : Words :=
                if hi : i < rank then FreeGroup.of (some ⟨i, hi⟩) else stable
              if code % 2 = 0 then generator else generator⁻¹
            let evaluate : List ℕ → (Words ⧸ N) := fun word =>
              QuotientGroup.mk' N ((word.map letter).prod)
            ∃ decider : List ℕ × List ℕ → Bool,
              Computable decider ∧
                ∀ u v : List ℕ, decider (u, v) = true ↔
                  ∃ conjugator : Words ⧸ N,
                    conjugator * evaluate u * conjugator⁻¹ = evaluate v
