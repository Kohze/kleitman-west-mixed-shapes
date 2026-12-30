import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

namespace Hooks

theorem extremeLetters (j k a i : ℝ) :
    (a-1)+j*(a-1)+(k+i-(j+2))-(k-(j+2)+1) =
    (j+1)*(a-1)+i-1 := by ring

theorem centeredCell (j k i a : ℝ) :
    j*(k+i-a-1-j)+2*((j+1)*(a-1)+i-1)-j*(k-1-j)
    =(j+2)*(a+i-2) := by ring

theorem volumeLinear (i a : ℝ) : i-a=(i-1)-(a-1) := by ring

theorem occupancy (L k v c : ℝ) (hv : 0 ≤ v) (hL : 2*L ≤ c*k) :
    L*v-c*k*v ≤ -c*k*v/2 := by
  linarith only [mul_le_mul_of_nonneg_right hL hv]

theorem shapeLimit (j k S P Q x y a b : ℝ)
    (hu : x ≤ (j+2)*(P+Q)*S-a)
    (hb : b ≤ a) (hy : y=x-k*S) :
    y ≤ (j+2)*(P+Q)*S-b-k*S := by linarith only [hu,hb,hy]

theorem packing (x y t : ℝ) (ht : 0 ≤ t) (h : x ≤ y) :
    x^2+y^2 ≤ (x-t)^2+(y+t)^2 := by
  linarith only [sq_nonneg t,mul_le_mul_of_nonneg_right h ht]

theorem concentration (x y : ℝ) (hx : 0 < x) (hy : 0 < y) :
    x^2+y^2 < (x+y)^2 := by linarith only [mul_pos hx hy]

theorem monotone (j p q a b : ℝ) (hp : p < q) (hl : b-a ≤ j*(q-p)) :
    (j+2)*p-a < (j+2)*q-b := by linarith only [hp,hl]

theorem affineDifference (t c r : ℝ) :
    (r*c^2+(t-r*c)^2)/2-(1-t)^2/2=
    (1-r*c)*t+(r*c^2+(r*c)^2-1)/2 := by ring

theorem armDifference (t : ℝ) : t^2/2-(1-t)^2/2=t-1/2 := by ring

theorem armSum (t : ℝ) : (1-t)^2/2+t^2/2=1/4+(t-1/2)^2 := by ring

theorem gain (j t : ℝ) :
    (j+2)*(1/4+t^2)-((j+2)/2-j*(1/2-t)) =
    (1/2-t)*(j-(j+2)*(1/2+t)) := by ring

theorem strictGain (j t : ℝ) (h : 2*(j+2)*t < j-2) (ht : t < 1/2) :
    0 < (1/2-t)*(j-(j+2)*(1/2+t)) := by
  exact mul_pos (sub_pos.mpr ht) (by linarith only [h])

theorem centralGap (j : ℝ) :
    ((j+2)/4-((j+2)/2-j/2))/2=(j-2)/8 := by ring

theorem rankFive :
    ((3:ℝ)+2)/4=5/4 := by ring

theorem spectralCost (D w x z : ℝ) :
    D*x-(D*z+(D-w)*(x-z))=w*(x-z) := by ring

end Hooks

#print axioms Hooks.extremeLetters
#print axioms Hooks.centeredCell
#print axioms Hooks.volumeLinear
#print axioms Hooks.occupancy
#print axioms Hooks.shapeLimit
#print axioms Hooks.packing
#print axioms Hooks.concentration
#print axioms Hooks.monotone
#print axioms Hooks.affineDifference
#print axioms Hooks.armDifference
#print axioms Hooks.armSum
#print axioms Hooks.gain
#print axioms Hooks.strictGain
#print axioms Hooks.centralGap
#print axioms Hooks.rankFive
#print axioms Hooks.spectralCost
