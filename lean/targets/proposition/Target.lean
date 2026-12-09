import Mathlib.Data.List.TakeWhile
import Mathlib.Logic.Function.Iterate

/-- Split at the entries that are strictly smaller than all preceding entries. -/
def dotted21ValleyRuns : List ℕ → List (List ℕ)
  | [] => []
  | valley :: tail =>
      (valley :: tail.takeWhile (fun x => decide (valley ≤ x))) ::
        dotted21ValleyRuns (tail.dropWhile (fun x => decide (valley ≤ x)))
termination_by w => w.length
decreasing_by
  exact Nat.lt_succ_of_le (List.length_dropWhile_le _ _)

/-- The dotted stack map in Proposition 3.5 reverses each run in place. -/
def dotted21Stack (w : List ℕ) : List ℕ :=
  (dotted21ValleyRuns w).map List.reverse |>.flatten

/-- Pop a smaller top entry, otherwise push, and flush once the input is empty. -/
private def dotted21WestRun (stack input : List ℕ) : List ℕ :=
  match input, stack with
  | [], stack => stack
  | x :: xs, [] => dotted21WestRun [x] xs
  | x :: xs, top :: rest =>
      if top < x then top :: dotted21WestRun rest (x :: xs)
      else dotted21WestRun (x :: top :: rest) xs
termination_by (input.length, stack.length)
decreasing_by all_goals simp_wf; omega

/-- Apply the dotted stack map followed by West's stack-sorting map. -/
def dotted21Machine (w : List ℕ) : List ℕ :=
  dotted21WestRun [] (dotted21Stack w)

/-- Yang, Shieh and Yu, Conjecture 6.2. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n → ∀ w : List ℕ, w.Perm (List.range' 1 n) →
    ∃ t : ℕ, (dotted21Machine^[t + 1]) w = (dotted21Machine^[t]) w
