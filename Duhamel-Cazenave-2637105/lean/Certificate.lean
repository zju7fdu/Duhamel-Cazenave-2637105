import Lean

/-! Exact integer certificate for the 13-vertex graph. The entries of each
matrix are indexed from zero. Every theorem below uses kernel reduction.
Real spectral theory and the passage from exp to log are given in the paper. -/
namespace DC2637105

abbrev EntryMatrix := Nat → Nat → Int
def indicator (p : Bool) : Int := if p then 1 else 0

def side (i : Nat) : Nat := if i == 0 then 0 else if i ≤ 6 then 1 else 2

def adjacent (i j : Nat) : Bool :=
  i != j && (i == 0 || j == 0 || side i == side j)

def A : EntryMatrix := fun i j => indicator (adjacent i j)
def L : EntryMatrix := fun i j =>
  (if i == j then (if i == 0 then 12 else 6) else 0) - A i j

def mul (X Y : EntryMatrix) (i j : Nat) : Int :=
  ((List.range 13).map (fun k => X i k * Y k j)).foldl (· + ·) 0

/- Columns 0..9 are peripheral differences e_i - e_last in each clique.
Column 10 is the side difference, 11 the peripheral indicator, 12 the cut vertex. -/
def pivot (j : Nat) := if j < 5 then 6 else 12
def vertex (j : Nat) := if j < 5 then j+1 else j+2

def S : EntryMatrix := fun i j =>
  if j < 10 then indicator (i == vertex j) - indicator (i == pivot j)
  else if j == 10 then indicator (side i == 1) - indicator (side i == 2)
  else if j == 11 then indicator (i != 0)
  else indicator (i == 0)

/- T is twelve times the inverse change of basis. -/
def T : EntryMatrix := fun i j =>
  if i < 10 then 12 * indicator (j == vertex i) - 2 * indicator (side j == side (pivot i))
  else if i == 10 then indicator (side j == 1) - indicator (side j == 2)
  else if i == 11 then indicator (j != 0)
  else 12 * indicator (j == 0)

def adjacencyBlocks : EntryMatrix := fun i j =>
  if i < 10 then -indicator (i == j)
  else if i == 10 then 5 * indicator (j == i)
  else if i == 11 then 5 * indicator (j == 11) + indicator (j == 12)
  else 12 * indicator (j == 11)

def laplacianBlocks : EntryMatrix := fun i j =>
  if i < 10 then 7 * indicator (i == j)
  else if i == 10 then indicator (j == i)
  else if i == 11 then indicator (j == 11) - indicator (j == 12)
  else 12 * (indicator (j == 12) - indicator (j == 11))

set_option maxHeartbeats 10000000
set_option maxRecDepth 100000

theorem degree_check : ∀ i : Fin 13,
    ((List.range 13).map (fun j => A i j)).foldl (· + ·) 0 =
      (if i.val == 0 then 12 else 6) := by decide

theorem simple_undirected : ∀ i j : Fin 13,
    adjacent i i = false ∧ adjacent i j = adjacent j i := by decide

theorem within_two_steps : ∀ i j : Fin 13,
    i = j ∨ adjacent i j = true ∨
    (adjacent i 0 = true ∧ adjacent 0 j = true) := by decide

theorem distance_two_witness : adjacent 1 7 = false := by decide

theorem invertibility_certificate : ∀ i j : Fin 13,
    mul T S i j = 12 * indicator (i == j) := by decide

theorem adjacency_certificate : ∀ i j : Fin 13,
    mul A S i j = mul S adjacencyBlocks i j := by decide

theorem laplacian_certificate : ∀ i j : Fin 13,
    mul L S i j = mul S laplacianBlocks i j := by decide

/- Clearing denominators in the degree-three Taylor lower bound for exp(7/10). -/
theorem exponential_certificate :
    2 * 6000 < 6000 + 4200 + 1470 + 343 ∧ 7 * 7 < 5 * 10 := by decide

#print axioms adjacency_certificate
#print axioms laplacian_certificate
end DC2637105
